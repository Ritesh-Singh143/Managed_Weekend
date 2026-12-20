@EndUserText.label: 'Change Employement Status'
define abstract entity ZI_EMPLOYEMENT_STATUS
  //  with parameters parameter_name : parameter_type
{
  @EndUserText.label: 'Employement Status'
//  @UI.defaultValue: 'X'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: Employementstatus' )
  status : abap_boolean;
}
