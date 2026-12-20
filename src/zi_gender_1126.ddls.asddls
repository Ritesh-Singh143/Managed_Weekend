@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gender Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory: #XS     // this helps to add dropdown feature
define view entity zi_gender_1126
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZDOMAIN_1126' )
{
         //  key domain_name,
         //  key value_position,
  key    language,
         @ObjectModel.text.element: [ 'description' ]
  key    value_low as value,
         text      as description
}
