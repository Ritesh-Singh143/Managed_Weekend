@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Education'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_EDUCATION_1126
  as projection on ZI_EDUCATION_1126
{
  key     Id,
  key     Coursetype,
          InstituitionName,
          BoardUniversity,
          MajorSubject,
          StartDate,
          EndDate,
          PassingYear,
          GradeType,
          GradeValue,
          Marks,
          TotMarks,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_MARKS_CALCULATION'
  virtual marksP : abap.dec(5,2),
          Remarks,
          Status,
          StatusCriticality,
          City,
          Country,
          CreatedBy,
          CreatedAt,
          LastChangedBy,
          LastChangedAt,
          LocalLastChangedBy,
          LocalLastChangedAt,
          /* Associations */
          _emp : redirected to parent ZC_EMPLOYEE_1126
}
