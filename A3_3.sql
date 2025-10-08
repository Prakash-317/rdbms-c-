declare
    dno number(10):=&dno;
begin 
    update emp set sal = sal-(sal*0.75/100) where deptno = dno; 

    if sql%rowcount>=1 then 
        commit;
        dbms_output.put_line('successfull');
    else
        rollback;
        dbms_output.put_line('Roll back');
    end if;
end;