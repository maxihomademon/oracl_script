#!/usr/bin/env python3
"""Oracle XE / PLAZA. check and source are read-only. Timers disabled on install."""
import os,sys,subprocess as sp,re,getpass,fcntl
from pathlib import Path
BASE=Path('/etc/rutoll-oracle-l2')
BIN=BASE/'oracle-l2.py'
SECRET=BASE/'plaza.password'
UNIT=Path('/etc/systemd/system')
JOBS={'exit-helper':'*-*-01 01:45:00','photos':'*-*-* *:15:00','transactions':'*-*-01 00:30:00','turns':'*-*-01 01:00:00'}
PROCS={'photos':'DEL_PH_DATA','transactions':'DEL_TRX_DATA','turns':'DEL_TURNS_DATA','exit-helper':'DEL_EH_DATA'}
OBJECTS='BLACKLISTED_PLATES DEVICES_HOME DEVICES_IOP EMERGENCY_PASSAGES EMERGENCY_TYPES ETS_PROVIDERS FARECODES FAREINFO FARES GRNZ JOURNEYINFO JOURNEYS LANE_IDS LANE_MODES LISTINFO MODULATION MODULATIONCODES MODULATIONINFO MOPOBSERVATIONCODES MOPTYPES OBE_CARDME OBE_ISSUERS OBE_MODELS OPERATIONCODES PARAMETERINFO PARAMETERS PASSAGEOBSERVATIONCODES PASSAGEOBSERVATION_COUNTERS PHOTOS PHOTOSTRACE RECEIPT_PARAMS ROAMING_SUBSCRIBERS ROAMING_TRANSACTIONS ROAMING_VERSIONS RUTOLL_COSTS STAFF STAFF_CARD STAFFINFO SUBSCRIBERS SUBSCRIBERS_EX TABLEINFO TABLES TRANSACTIONS TRAVEL_TIMES TURN_REPORT TURNS SEQ_STAFF STAFF_CARD_ID STAFF_ID TABLES_ID'.split()
def need(ok,msg):
    if not ok: raise SystemExit(msg)
def sql(body,pw=None,commit=False,redact=None):
    login='connect / as sysdba' if pw is None else 'connect plaza/"'+pw+'"@//localhost:1521/XE'
    data="""whenever sqlerror exit failure rollback
whenever oserror exit failure rollback
set define off
set echo off
set verify off
"""+login+"""
set heading off
set feedback off
set pagesize 0
set linesize 300
set trimspool on
set serveroutput on size unlimited
set sqlblanklines on
begin
 if sys_context('USERENV','CON_NAME') <> 'CDB$ROOT' or upper(sys_context('USERENV','DB_NAME')) <> 'XE' or user <> '"""+('SYS' if pw is None else 'PLAZA')+"""' then
 raise_application_error(-20001,'Unexpected database or user');
 end if;
end;
/
"""+body+'\n'+('commit;\n' if commit else '')+'prompt L2_OK\nexit success rollback\n'
    p=sp.run(['docker','exec','-i','-u','oracle','oracle-xe-21c-db','sqlplus','-s','-L','/nolog'],input=data,text=True,stdout=sp.PIPE,stderr=sp.STDOUT)
    out=p.stdout.strip()
    if redact: out=out.replace(redact,'***')
    if pw: out=out.replace(login,'[login]').replace(pw,'***')
    print(out,flush=True)
    need(p.returncode==0 and out.endswith('L2_OK') and not re.search(r'(?m)^\s*(ORA|SP2|PLS)-\d+',out),'Ошибка SQL*Plus. Проверьте журнал и состояние базы.')
    return out
def password():
    p=getpass.getpass('Пароль PLAZA: ')
    need(p and not any(c in p for c in '"\r\n\x00'),'Недопустимый пароль')
    return p
def units(j):
    name='oracle-delete-'+j+'-data'
    return {name+'.service':f"""[Unit]
Description=Oracle PLAZA cleanup {j}
After=docker.service

[Service]
Type=oneshot
UMask=0077
TimeoutStartSec=infinity
ExecStart=/usr/bin/python3 -I {BIN} run {j}
""",name+'.timer':f"""[Unit]
Description=Schedule Oracle PLAZA cleanup {j}

[Timer]
OnCalendar={JOBS[j]}
Persistent=false
AccuracySec=1s
Unit={name}.service

[Install]
WantedBy=timers.target
"""}
def checkproc(j):
    name=PROCS[j]
    return f"""declare n number;
begin
 select count(*) into n from user_objects where object_type='PROCEDURE' and object_name='{name}' and status='VALID';
 if n<>1 then raise_application_error(-20002,'Missing or invalid {name}'); end if;
end;
/
"""
def cleanup(j):
    call='PLAZA.'+PROCS[j]+'('+('HOURCOUNTER=>2' if j=='photos' else 'MONTHCOUNTER=>-1')+', ROWSCOUNTER=>10000);'
    if j in ('photos','exit-helper'): return 'begin '+call+' end;\n/'
    extra=' and TOREAD_L3 is null' if j=='transactions' else ''
    return f"""declare n number;
begin
 select ceil(count(*)/10000) into n from PLAZA.{j.upper()}
 where DT < add_months(trunc(sysdate,'MM'),-1)-3/24{extra};
 dbms_output.put_line('Batches: '||n);
 for i in 1..n loop
  {call}
  commit;
 end loop;
end;
 /""".replace('\n /','\n/')
def nts(apply):
    names=','.join("'"+n+"'" for n in OBJECTS)
    result=sql(f"""select 'PREFIX='||value from v$parameter where name='common_user_prefix';
select 'ACCOUNT='||username||' '||account_status from dba_users where username in ('NTS','C##NTS');
select 'OBJ='||object_name from dba_objects where owner='PLAZA' and status='VALID' and object_name in ({names}) and
 ((object_type in ('TABLE','VIEW') and object_name not in ({','.join(repr(x) for x in OBJECTS[-4:])})) or (object_type='SEQUENCE' and object_name in ({','.join(repr(x) for x in OBJECTS[-4:])})));
select 'CONFLICT='||object_name from dba_objects where owner='NTS' and object_name in ({names}) and object_type not in ('SYNONYM','INDEX','TRIGGER','CONSTRAINT');
select 'CONFLICT='||synonym_name from dba_synonyms where owner='NTS' and synonym_name in ({names}) and (table_owner<>'PLAZA' or table_name<>synonym_name or db_link is not null);
""")
    missing=set(OBJECTS)-set(re.findall(r'OBJ=(\w+)',result))
    print('Отсутствуют или неверный тип:', sorted(missing))
    if not apply: return
    need('ACCOUNT=NTS OPEN' in result and not missing and 'CONFLICT=' not in result,'Нужен существующий открытый NTS, все объекты и отсутствие конфликтов.')
    statements=[]
    for i,n in enumerate(OBJECTS):
        priv='SELECT' if i>=46 else 'DELETE, INSERT, SELECT, UPDATE'
        statements.extend([f'grant {priv} on PLAZA.{n} to NTS;',f'create or replace synonym NTS.{n} for PLAZA.{n};'])
    sql('\n'.join(statements))
DDL={'DEL_EH_DATA': "create procedure PLAZA.DEL_EH_DATA (monthCounter in number, rowsCounter in number)\n    is\n    sec_en number;\n    sec_ex number;\n    step_ex number;\n    step_en number;\nBEGIN\n    if rowsCounter is null or rowsCounter not between 1 and 10000 or trunc(rowsCounter)<>rowsCounter or monthCounter is null or monthCounter > -1 or trunc(monthCounter)<>monthCounter then raise_application_error(-20100,'Invalid retention or batch'); end if;\n    select count(*) into sec_ex from plaza.section_exits where entry_dt < add_months(trunc(sysdate,'mm'),monthCounter);\n    select count(*) into sec_en from plaza.section_entries where entry_dt < add_months(trunc(sysdate,'mm'),monthCounter);\n\n    -- Count steps to delete sec_ex / sec_en\n    select round(sec_ex/rowsCounter)+1 into step_ex from dual;\n    select round(sec_en/rowsCounter)+1 into step_en from dual;\n\n    DBMS_OUTPUT.PUT_LINE('ITERATION DELETING SECTION-EXITS DATA - '||step_ex);\n    DBMS_OUTPUT.PUT_LINE('ITERATION DELETING SECTION-ENTRIES DATA - '||step_en);\n\n    -- Loop to delete sec_ex\n    loop\n        DBMS_OUTPUT.PUT_LINE('CURRENT ITERATION DELETING SECTION-EXITS DATA - '||step_ex);\n        select step_ex-1 into step_ex from dual;\n        delete from plaza.section_exits where entry_dt < add_months(trunc(sysdate,'mm'),monthCounter) and rownum <= rowsCounter;\n        commit;\n        exit when step_ex = 0;\n    end loop;\n\n    -- Loop to delete sec_en\n    loop\n        DBMS_OUTPUT.PUT_LINE('CURRENT ITERATION DELETING SECTION-ENTRIES DATA - '||step_en);\n        select step_en-1 into step_en from dual;\n        delete from plaza.section_entries where entry_dt < add_months(trunc(sysdate,'mm'),monthCounter) and rownum <= rowsCounter;\n        commit;\n        exit when step_en = 0;\n    end loop;\n    commit;\nEND;", 'DEL_PH_DATA': "create procedure PLAZA.DEL_PH_DATA (hourCounter in number, rowsCounter in number) is\n    cutoff date;\n    batches number;\nBEGIN\n if hourCounter is null or hourCounter<2 or rowsCounter is null or rowsCounter not between 1 and 10000 or trunc(rowsCounter)<>rowsCounter then raise_application_error(-20100,'Invalid retention or batch'); end if;\n cutoff := trunc(sysdate,'HH')-3/24-hourCounter/24;\n select ceil(count(*)/rowsCounter) into batches from PLAZA.PHOTOS where dt<cutoff and toread_l3 is null;\n for i in 1..batches loop\n  delete from PLAZA.PHOTOS where dt<cutoff and toread_l3 is null and rownum<=rowsCounter;\n  exit when sql%rowcount=0;\n  commit;\n end loop;\nEND;", 'DEL_TRX_DATA': "create procedure PLAZA.DEL_TRX_DATA (monthCounter in number, rowsCounter in number)\n    is\n\nmatches number;\nBEGIN\n    if rowsCounter is null or rowsCounter not between 1 and 10000 or trunc(rowsCounter)<>rowsCounter or monthCounter is null or monthCounter > -1 or trunc(monthCounter)<>monthCounter then raise_application_error(-20100,'Invalid retention or batch'); end if;\n    FOR x IN (\n        select rowid as rid, VEHICLEUUID, UUID, PASSAGE_TYPE, MOP_TYPE,DT\n        from PLAZA.TRANSACTIONS\n        where dt < add_months(trunc(sysdate, 'mm'), monthCounter)-3/24\n          and TOREAD_L3 is null\n          and rownum <= rowsCounter\n          for update nowait\n        )\n        LOOP\n            select count(*) into matches from PLAZA.TRANSACTIONS where UUID=x.UUID and rownum<=2;\n            if matches<>1 then raise_application_error(-20101,'Null or duplicate TRANSACTIONS.UUID'); end if;\n            select count(*) into matches from PLAZA.TRANSACTIONS where VEHICLEUUID=x.VEHICLEUUID and rownum<=2;\n            if matches<>1 then raise_application_error(-20101,'Null or duplicate TRANSACTIONS.VEHICLEUUID'); end if;\n            -- Delete transactions data from foreign tables\n            if x.PASSAGE_TYPE = 2 then\n                delete from PLAZA.ROAMING_TRANSACTIONS where VEHICLEUUID = x.VEHICLEUUID;\n            end if;\n            if x.MOP_TYPE = 12 then\n                delete from PLAZA.SLIPS where UUID = x.UUID;\n            end if;\n            delete from PLAZA.TRANSACTIONS_EX where UUID = x.UUID;\n            delete from PLAZA.GRNZ where VEHICLEUUID = x.VEHICLEUUID;\n            delete from PLAZA.PHOTOSTRACE where VEHICLEUUID = x.VEHICLEUUID;\n            -- Delete transactions\n            delete from PLAZA.TRANSACTIONS where rowid=x.rid and dt < add_months(trunc(sysdate, 'mm'), monthCounter)-3/24 and TOREAD_L3 is null;\n            if sql%rowcount<>1 then raise_application_error(-20102,'Row changed'); end if;\n        END LOOP;\nEND;", 'DEL_TURNS_DATA': "create procedure PLAZA.DEL_TURNS_DATA (monthCounter in number, rowsCounter in number)\n    is\nmatches number;\nBEGIN\n    if rowsCounter is null or rowsCounter not between 1 and 10000 or trunc(rowsCounter)<>rowsCounter or monthCounter is null or monthCounter > -1 or trunc(monthCounter)<>monthCounter then raise_application_error(-20100,'Invalid retention or batch'); end if;\n    FOR x IN (\n        select rowid as rid, UUID,DEVICE_ID from plaza.turns\n        where dt < add_months(trunc(sysdate, 'mm'), monthCounter)-3/24\n          and rownum <= rowsCounter\n          for update nowait\n        )\n        LOOP\n            select count(*) into matches from PLAZA.TURNS where UUID=x.UUID and rownum<=2;\n            if matches<>1 then raise_application_error(-20101,'Null or duplicate TURNS.UUID'); end if;\n            -- Delete turns data from foreign tables\n            if x.DEVICE_ID != 'dw' then\n                delete from PLAZA.TURN_REPORT where uuid = x.uuid;\n                delete from PLAZA.TURN_REPORT_EX where uuid = x.uuid;\n                delete from PLAZA.FISCALOPERATIONS where TURNUUID = x.uuid;\n            end if;\n            -- Delete turns\n            delete from PLAZA.TURNS where rowid=x.rid and dt < add_months(trunc(sysdate, 'mm'), monthCounter)-3/24;\n            if sql%rowcount<>1 then raise_application_error(-20102,'Row changed'); end if;\n        END LOOP;\nEND;"}
DEPS={'photos':'PHOTOS.DT,TOREAD_L3','transactions':'TRANSACTIONS.DT,TOREAD_L3,VEHICLEUUID,UUID,PASSAGE_TYPE,MOP_TYPE ROAMING_TRANSACTIONS.VEHICLEUUID SLIPS.UUID TRANSACTIONS_EX.UUID GRNZ.VEHICLEUUID PHOTOSTRACE.VEHICLEUUID','turns':'TURNS.DT,UUID,DEVICE_ID TURN_REPORT.UUID TURN_REPORT_EX.UUID FISCALOPERATIONS.TURNUUID','exit-helper':'SECTION_ENTRIES.ENTRY_DT SECTION_EXITS.ENTRY_DT'}
def inspect_jobs(jobs,p):
    deps=[x.split('.') for j in jobs for x in DEPS[j].split()]
    tables=','.join(repr(t) for t,c in deps)
    names=','.join(repr(PROCS[j]) for j in jobs)
    r=sql(f"""select 'COL='||table_name||'.'||column_name from user_tab_columns where table_name in ({tables});
select 'FOUND='||object_name||' '||status from user_objects where object_name in ({names});
select 'TRIGGER='||table_name||' '||trigger_name from user_triggers where table_name in ({tables}) and status='ENABLED' and triggering_event like '%DELETE%';
select 'DB time '||to_char(sysdate,'YYYY-MM-DD HH24:MI:SS')||' UTC '||to_char(sys_extract_utc(systimestamp),'YYYY-MM-DD HH24:MI:SS') from dual;
select 'Space MiB '||tablespace_name||' '||round(sum(bytes)/1048576) from user_segments group by tablespace_name;
""",p)
    cols=set(re.findall(r'COL=([A-Z0-9_.]+)',r))
    missing=[t+'.'+k for t,c in deps for k in c.split(',') if t+'.'+k not in cols]
    if missing: print('Недостающие столбцы:',missing)
    return r,missing
def main(a):
    os.umask(0o077)
    need(os.geteuid()==0,'Используйте sudo')
    cmd=a[0] if a else 'check'
    if cmd in ('audit','prepare','print-sql'):
        jobs=a[1:] or list(JOBS)
        need(all(j in JOBS for j in jobs),'photos transactions turns exit-helper')
        if cmd=='print-sql':
            for j in jobs: print(DDL[PROCS[j]]+'\n/')
            return
        p=password()
        r,missing=inspect_jobs(jobs,p)
        if cmd=='prepare':
            need(not missing,'Проверьте зависимости')
            for j in jobs:
                n=PROCS[j]
                if 'FOUND='+n+' ' in r:
                    print('Существующий объект сохранён:',n)
                    sql(checkproc(j),p)
                    continue
                sql(DDL[n]+'\n/\nshow errors procedure PLAZA.'+n+'\n'+checkproc(j),p)
            return
        for j in jobs:
            for t in (['SECTION_ENTRIES','SECTION_EXITS'] if j=='exit-helper' else [j.upper()]):
                if any(m.startswith(t+'.') for m in missing): continue
                datecol='ENTRY_DT' if j=='exit-helper' else 'DT'
                cutoff="trunc(sysdate,'HH')-3/24-2/24" if j=='photos' else "add_months(trunc(sysdate,'MM'),-1)"+('' if j=='exit-helper' else '-3/24')
                extra=' and TOREAD_L3 is null' if j in ('transactions','photos') else ''
                sql(f"select '{t} cutoff '||to_char({cutoff},'YYYY-MM-DD HH24:MI:SS')||' candidates '||count(*) from PLAZA.{t} where {datecol}<{cutoff}{extra};",p)
        return
    if cmd=='check':
        sql("""show con_name
select object_name,status from dba_objects where owner='PLAZA' and object_type='PROCEDURE' and object_name in ('DEL_PH_DATA','DEL_TRX_DATA','DEL_TURNS_DATA','DEL_EH_DATA','SHRINK_TABLE');
select object_name,position,argument_name,data_type from dba_arguments where owner='PLAZA' and object_name in ('DEL_PH_DATA','DEL_TRX_DATA','DEL_TURNS_DATA','DEL_EH_DATA') order by 1,2;
select 'Cutoff '||to_char(add_months(trunc(sysdate,'MM'),-1)-3/24,'YYYY-MM-DD HH24:MI:SS') from dual;
select 'Transactions '||count(*) from PLAZA.transactions where dt<add_months(trunc(sysdate,'MM'),-1)-3/24 and toread_l3 is null;
select 'Turns '||count(*) from PLAZA.turns where dt<add_months(trunc(sysdate,'MM'),-1)-3/24;
select table_name,trigger_name,triggering_event from dba_triggers where table_owner='PLAZA' and status='ENABLED' and triggering_event like '%DELETE' || '%' and table_name in ('TRANSACTIONS','TURNS','PHOTOS');""")
        nts(False)
    elif cmd=='source':
        sql("""select name||' '||line||' '||rtrim(text) from dba_source where owner='PLAZA' and type='PROCEDURE' and name in ('DEL_PH_DATA','DEL_TRX_DATA','DEL_TURNS_DATA','DEL_EH_DATA') order by name,line;""")
    elif a==['create-nts']:
        r=sql("select 'PREFIX=['||value||']' from v$parameter where name='common_user_prefix';\nselect 'EXISTS='||username from dba_users where username='NTS';")
        need('PREFIX=[]' in r and 'EXISTS=' not in r,'Создание NTS остановлено. Проверьте префикс и существующие учётные записи.')
        p=getpass.getpass('Новый пароль NTS: ')
        need(re.fullmatch('[A-Za-z0-9_#!@.-]{14,30}',p) and p==getpass.getpass('Повторите пароль: '),'Нужны совпадающие пароли 14–30 символов A-Z a-z 0-9 _#!@.-')
        sql(f'create user NTS identified by "{p}" container=all;\ngrant create session to NTS container=current;', redact=p)
    elif a==['grant-nts']: nts(True)
    elif cmd=='install':
        jobs=a[1:] or list(JOBS)
        need(all(j in JOBS for j in jobs),'Unknown job')
        files={k:v for j in jobs for k,v in units(j).items()}
        for name in files:
            for d in (UNIT,Path('/lib/systemd/system'),Path('/usr/lib/systemd/system'),Path('/run/systemd/system')):
                need(not os.path.lexists(d/name),'Уже существует '+str(d/name))
        need(not os.path.lexists(BASE),'Уже существует '+str(BASE))
        p=password()
        sql('show user\n'+''.join(checkproc(j) for j in jobs),p)
        BASE.mkdir(mode=0o700)
        SECRET.write_text(p)
        SECRET.chmod(0o600)
        BIN.write_bytes(Path(__file__).read_bytes())
        for name,body in files.items():
            (UNIT/name).write_text(body)
            (UNIT/name).chmod(0o644)
        sp.run(['systemctl','daemon-reload'],check=True)
        print('Установлено. Таймеры выключены.')
    elif len(a)==2 and cmd=='run' and a[1] in PROCS:
        with (BASE/'lock').open('w') as lock:
            fcntl.flock(lock,fcntl.LOCK_EX)
            sql(checkproc(a[1])+cleanup(a[1]),SECRET.read_text(),True)
    else: raise SystemExit('audit | prepare | print-sql | check | source | install | create-nts | grant-nts | run photos|transactions|turns|exit-helper')
if __name__=='__main__': main(sys.argv[1:])
