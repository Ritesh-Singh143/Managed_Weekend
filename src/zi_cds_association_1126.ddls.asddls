@AbapCatalog.sqlViewName: 'ZI_CDS_ASSOCI'
@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Associations'
@Metadata.ignorePropagatedAnnotations: true
define view ZI_CDS_ASSOCIATION_1126
  as select from zrs_cust_1126 _cust
  association [1..*] to zrs_order_1126 as _ord on _cust.customer_id = _ord.customer_id
{
  key customer_id                       as CustomerId,
      cust_name                         as CustName,
      city                              as City,
      _ord.amount                       as Amount, //Adhoc Association
      _ord[ amount = 4000.00 ].order_id as OrderId, //Path Expression
      _ord[ amount = 4000.00 ].amount   as Amount2, //Path Expression
      _ord //Exposed Association
}
