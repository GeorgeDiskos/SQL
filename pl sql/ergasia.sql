SET SERVEROUTPUT ON;

DECLARE
   
    num1 NUMBER;
    num2 NUMBER;
    sum NUMBER;
BEGIN
   
    num1 := 10;
    num2 := 20;

    sum := num1 + num2;

    DBMS_OUTPUT.PUT_LINE('The sum of ' || num1 || ' και ' || num2 || ' is: ' || sum);
END;
/
