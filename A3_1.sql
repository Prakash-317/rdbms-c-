declare
    v number(10):=&v;
    Total number(20);
    dno number(10);
begin
    update emp set sal = (sal*05) where empno=v;

    select deptno into dno from emp where empno=v;

    select sum(sal) into total from emp where deptno = dno;

    if total>5500 then
        rollback;
    else
        commit;
    end if;
end;