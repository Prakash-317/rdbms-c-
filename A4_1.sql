declare
    cursor emp_c is select * from emp order by empno;
    emp_r emp_c%rowtype;
begin
    open emp_c;
    loop 
        fetch emp_c into emp_r;
        if emp_c%found then
            dbms_output.put_line('Employee '||'  '||emp_r.empno||'  '||emp_r.ename||'  '||emp_r.job||'  '||emp_r.sal);
        else
            dbms_output.put_line('finish');
            exit;
        end if;
    end loop;
end;
