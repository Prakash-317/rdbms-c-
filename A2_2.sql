DECLARE
    a NUMBER := &a;  
    b NUMBER := &b;  
    add_res NUMBER;
    sub_res NUMBER;
    mul_res NUMBER;
    div_res NUMBER;
BEGIN
    add_res := a + b;
    sub_res := a - b;
    mul_res := a * b;

    IF b != 0 THEN
        div_res := a / b;
    ELSE
        div_res := NULL;
        DBMS_OUTPUT.PUT_LINE('Division not possible (division by zero).');
    END IF;

    DBMS_OUTPUT.PUT_LINE('Addition: ' || add_res);
    DBMS_OUTPUT.PUT_LINE('Subtraction: ' || sub_res);
    DBMS_OUTPUT.PUT_LINE('Multiplication: ' || mul_res);
    IF b != 0 THEN
        DBMS_OUTPUT.PUT_LINE('Division: ' || div_res);
    END IF;
END;
/
