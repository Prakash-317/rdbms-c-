declare
    dno number(10):=&dno;
begin
    update emp set sal = sal + 2000 where deptno = dno;

    if sql%rowcount <=4 then
        commit;
        dbms_output.put_line('tranjection ');
    else
        rollback;
        dbms_output.put_line('not tranjection');
    end if;
end;