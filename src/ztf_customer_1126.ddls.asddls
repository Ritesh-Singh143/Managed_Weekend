@ClientHandling.type: #CLIENT_DEPENDENT
@ClientHandling.algorithm: #SESSION_VARIABLE
@EndUserText.label: 'Table Function for Customer'
define table function ZTF_CUSTOMER_1126
  with parameters
    p_cust_id : abap.char(5)
returns
{

  client      : abap.clnt;
  customer_id : abap.char(5);
  cust_name   : abap.char(20);
  city        : abap.char(20);

}
implemented by method
  zcl_table_func=>get_data;