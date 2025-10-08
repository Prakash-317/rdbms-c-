DECLARE
    CURSOR c1 IS 
        SELECT 
            t1.cust_no,
            t1.cust_name,
            t1.city,
            t2.bill_mon,
            t2.prev_read,
            t2.curr_read,
            t2.unit_price
        FROM 
            customer_mst t1, customer_dtl t2
        WHERE 
            t1.cust_no = t2.cust_no;

    var_c1 c1%ROWTYPE;
    unit_price NUMBER(10,2);
    amount     NUMBER(10,2);
    total_cum  NUMBER(10,2);
BEGIN
    OPEN c1;

    DBMS_OUTPUT.PUT_LINE('       Electricity Consumption Report');
    DBMS_OUTPUT.PUT_LINE('       Current Date: ' || TO_CHAR(SYSDATE, 'DD-MON-YYYY'));
    DBMS_OUTPUT.PUT_LINE('______________________________________________');
    DBMS_OUTPUT.PUT_LINE('Cust No   Name                 Amount     City');
    DBMS_OUTPUT.PUT_LINE('______________________________________________');

    total_cum := 0;

    LOOP
        FETCH c1 INTO var_c1;
        EXIT WHEN c1%NOTFOUND;

        unit_price := var_c1.curr_read - var_c1.prev_read;
        amount := var_c1.unit_price * unit_price;
        total_cum := total_cum + amount;

        DBMS_OUTPUT.PUT_LINE(
            RPAD(var_c1.cust_no, 10) ||
            RPAD(var_c1.cust_name, 20) ||
            RPAD(TO_CHAR(amount, '9999.99'), 10) ||
            RPAD(var_c1.city, 10)
        );
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('______________________________________________');
    DBMS_OUTPUT.PUT_LINE('Total Consumption Amount: ' || TO_CHAR(total_cum, '999999.99'));

    CLOSE c1;
END;
/
