CLASS zcl_create_data_1126 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES : if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_CREATE_DATA_1126 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DELETE FROM zrs_cust_1126.
    DELETE FROM zrs_order_1126.

    INSERT zrs_cust_1126 FROM TABLE @( VALUE #( ( customer_id = 'C1000' cust_name = 'JOHN'  city = 'HYDERABAD' )
                                                ( customer_id = 'C2000' cust_name = 'MIKE'  city = 'MUMBAI' )
                                                ( customer_id = 'C3000' cust_name = 'DAVID' city = 'CHENNAI' )
                                                ( customer_id = 'C4000' cust_name = 'SMITH' city = 'DELHI' )
                                                ( customer_id = 'C5000' cust_name = 'JAMES' city = 'PUNE' )
    ) ).

    INSERT zrs_order_1126 FROM TABLE @( VALUE #( ( order_id = 'O10001' customer_id = 'C1000' amount = '1000.00' )
                                                 ( order_id = 'O10002' customer_id = 'C1000' amount = '2000.00' )
                                                 ( order_id = 'O10003' customer_id = 'C2000' amount = '3000.00' )
                                                 ( order_id = 'O10004' customer_id = 'C3000' amount = '4000.00' )
                                                 ( order_id = 'O10005' customer_id = 'C6000' amount = '5000.00' ) ) ).

  ENDMETHOD.
ENDCLASS.
