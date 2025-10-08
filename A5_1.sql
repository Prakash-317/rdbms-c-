declare 
    d_no dept.deptno%type:=&d_no;
    d_name dept.dname%type;
    d_loc dept.loc%type;
begin
    select deptno,dname,loc into d_no,d_name,d_loc from dept;
    dbms_output.put_line('Name '||d_name);
    dbms_output.put_line('location '||d_loc);
exception
    when no_data_found then
        dbms_output.put_line('nodata found');
    when others then
        dbms_output.put_line('errro');
    end;
