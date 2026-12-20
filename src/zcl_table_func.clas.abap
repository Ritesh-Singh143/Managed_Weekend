CLASS zcl_table_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES : if_oo_adt_classrun,
      if_amdp_marker_hdb.

    CLASS-METHODS : get_data FOR TABLE FUNCTION ztf_customer_1126.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TABLE_FUNC IMPLEMENTATION.


  METHOD get_data BY DATABASE FUNCTION
                  FOR HDB
                  LANGUAGE SQLSCRIPT
                  OPTIONS READ-ONLY
                  USING zrs_cust_1126.

    RETURN select client,
                  customer_id,
                  cust_name,
                  city
                  from zrs_cust_1126
                  where customer_id = :p_cust_id;
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.
ENDCLASS.
