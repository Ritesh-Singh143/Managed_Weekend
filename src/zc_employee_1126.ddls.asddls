@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Consumption View for Employee'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_EMPLOYEE_1126
  provider contract transactional_query
  as projection on ZI_EMPLOYEE_1126
{
  key Id,
      Firstname,
      Lastname,
      Age,
      Gender,
      Dob,
      City,
      Country,
      Designation,
      Employementstatus,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      /* Associations */
      _edu : redirected to composition child ZC_EDUCATION_1126
}
