@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Education'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_EDUCATION_1126
  as select from zeducation_1126
  association to parent ZI_EMPLOYEE_1126 as _emp on $projection.Id = _emp.Id
{
  key id                    as Id,
  key coursetype            as Coursetype,
      instituition_name     as InstituitionName,
      board_university      as BoardUniversity,
      major_subject         as MajorSubject,
      start_date            as StartDate,
      end_date              as EndDate,
      passing_year          as PassingYear,
      grade_type            as GradeType,
      grade_value           as GradeValue,
      marks                 as Marks,
      tot_marks             as TotMarks,
      remarks               as Remarks,
      status                as Status,
      case status
      when 'X' then '3'    
      else '1'
      end                   as StatusCriticality,
      city                  as City,
      country               as Country,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      _emp
}
