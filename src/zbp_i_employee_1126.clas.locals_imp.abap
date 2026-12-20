CLASS lhc__edu DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS determineRemarks FOR DETERMINE ON MODIFY
       keys FOR _edu~determineRemarks.

ENDCLASS.

CLASS lhc__edu IMPLEMENTATION.

  METHOD determineRemarks.
    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
    ENTITY _edu ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_education).

    LOOP AT lt_education INTO DATA(ls_educ).
      MODIFY ENTITIES OF zi_employee_1126 IN LOCAL MODE
      ENTITY _edu UPDATE FIELDS ( Remarks )
      WITH VALUE #( ( %tky    = ls_educ-%tky
                      Remarks = COND #( WHEN ls_educ-Marks < 40 THEN 'Failed'
                                        WHEN ls_educ-Marks > 40 AND ls_educ-Marks < 60 THEN 'Good'
                                        WHEN ls_educ-Marks > 60 AND ls_educ-Marks < 90 THEN 'Very Good'
                                        ELSE 'Excellent' ) ) ).
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lhc__emp DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      keys REQUEST requested_authorizations FOR _emp RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR _emp RESULT result.
    METHODS terminateemployee FOR MODIFY
       keys FOR ACTION _emp~terminateemployee RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      keys REQUEST requested_features FOR _emp RESULT result.
    METHODS changeemployementstatus FOR MODIFY
       keys FOR ACTION _emp~changeemployementstatus RESULT result.
    METHODS changestatus FOR MODIFY
       keys FOR ACTION _emp~changestatus RESULT result.
    METHODS createentry FOR MODIFY
       keys FOR ACTION _emp~createentry.

    METHODS createstaticentry FOR MODIFY
       keys FOR ACTION _emp~createstaticentry.
    METHODS validateage FOR VALIDATE ON SAVE
       keys FOR _emp~validateage.
    METHODS getdefaultsforcreate FOR READ
      keys FOR FUNCTION _emp~getdefaultsforcreate RESULT result.

ENDCLASS.

CLASS lhc__emp IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
      ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_employees).

    result = VALUE #( FOR ls_emp IN lt_employees ( %tky = ls_emp-%tky
                                                   %features-%action-terminateEmployee = COND #( WHEN ls_emp-Employementstatus = abap_true THEN if_abap_behv=>fc-o-enabled
                                                                                                 ELSE if_abap_behv=>fc-o-disabled )  ) ).
  ENDMETHOD.


  METHOD terminateEmployee.
    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
    ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_employees).

    LOOP AT lt_employees INTO DATA(ls_employee).
      MODIFY ENTITIES OF zi_employee_1126 IN LOCAL MODE
      ENTITY _emp UPDATE FIELDS ( Employementstatus )
      WITH VALUE #( ( %tky              = ls_employee-%tky
                      Employementstatus = abap_false ) ).
    ENDLOOP.

    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
    ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_employees2).

    result = VALUE #( FOR ls_emp IN lt_employees2 ( %tky   = ls_emp-%tky
                                                    %param = ls_emp ) ).
  ENDMETHOD.



  METHOD changeEmployementStatus.
    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
      ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_employees).

    LOOP AT lt_employees INTO DATA(ls_employee).
      MODIFY ENTITIES OF zi_employee_1126 IN LOCAL MODE
      ENTITY _emp UPDATE FIELDS ( Employementstatus )
      WITH VALUE #( ( %tky              = ls_employee-%tky
                      Employementstatus = COND #( WHEN ls_employee-Employementstatus = abap_false THEN abap_true ELSE abap_false )  ) ).
    ENDLOOP.

    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
    ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_employees2).

    result = VALUE #( FOR ls_emp IN lt_employees2 ( %tky   = ls_emp-%tky
                                                    %param = ls_emp ) ).
  ENDMETHOD.

  METHOD changeStatus.

    LOOP AT keys INTO DATA(ls_key).
      MODIFY ENTITIES OF zi_employee_1126 IN LOCAL MODE
          ENTITY _emp UPDATE FIELDS ( Employementstatus )
          WITH VALUE #( ( %tky              = ls_key-%tky
                          Employementstatus = ls_key-%param-status ) ).

    ENDLOOP.

    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
       ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
       RESULT DATA(lt_employees).

    result = VALUE #( FOR ls_emp IN lt_employees ( %tky   = ls_emp-%tky
                                                   %param = ls_emp ) ).
  ENDMETHOD.

  METHOD CreateEntry.
    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
         ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
         RESULT DATA(lt_employees).

    LOOP AT lt_employees INTO DATA(ls_employee).
      MODIFY ENTITIES OF zi_employee_1126 IN LOCAL MODE
            ENTITY _emp CREATE FIELDS ( Firstname Lastname Age Gender )
            WITH VALUE #( ( %cid      = keys[ KEY entity %key = ls_employee-%key ]-%cid
                            %is_draft = keys[ KEY entity %key = ls_employee-%key ]-%param-%is_draft
                            %data     = CORRESPONDING #( ls_employee EXCEPT Id ) ) )
                            MAPPED mapped
                            FAILED failed
                            REPORTED reported.
    ENDLOOP.


  ENDMETHOD.

  METHOD CreateStaticEntry.

    MODIFY ENTITIES OF zi_employee_1126 IN LOCAL MODE
              ENTITY _emp CREATE FROM VALUE #( FOR ls_key IN keys ( %cid      = ls_key-%cid
                                                                    %is_draft = ls_key-%param-%is_draft
                                                                    Firstname = 'Mr'
                                                                    Lastname  = 'Singh'
                                                                    %control  = VALUE #( Firstname = if_abap_behv=>mk-on
                                                                                         Lastname  = if_abap_behv=>mk-off ) ) )
              MAPPED mapped
              FAILED failed
              REPORTED reported.

  ENDMETHOD.

  METHOD validateAge.
    READ ENTITIES OF zi_employee_1126 IN LOCAL MODE
             ENTITY _emp ALL FIELDS WITH CORRESPONDING #( keys )
             RESULT DATA(lt_employees).

    LOOP AT lt_employees INTO DATA(ls_employee).
      IF ls_employee-Age < 20.
        failed-_emp = VALUE #( ( %tky = ls_employee-%tky ) ).
        reported-_emp = VALUE #( ( %tky = ls_employee-%tky
                                   %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                 text     = 'Age must be greater than 20' ) ) ).
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD GetDefaultsForCreate.
  result = VALUE #( for ls_key in keys ( %cid = ls_key-%cid
                                         %param-City  = 'Hyderabad'
*                                         %param-Country = 'India'
                                           ) ).
  ENDMETHOD.

ENDCLASS.
