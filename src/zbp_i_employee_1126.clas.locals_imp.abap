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

ENDCLASS.
