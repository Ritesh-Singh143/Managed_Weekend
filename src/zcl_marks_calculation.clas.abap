CLASS zcl_marks_calculation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES : if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_marks_calculation IMPLEMENTATION.
  METHOD if_sadl_exit_calc_element_read~calculate.

    DATA : lt_original_data TYPE STANDARD TABLE OF zc_education_1126 WITH DEFAULT KEY.

    lt_original_data = CORRESPONDING #( it_original_data ).

    LOOP AT lt_original_data ASSIGNING FIELD-SYMBOL(<lfs_data>).
      <lfs_data>-marksP = ( <lfs_data>-Marks / <lfs_data>-TotMarks ) * 100.
    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_original_data ).

  ENDMETHOD.

  METHOD if_sadl_exit_calc_element_read~get_calculation_info.

    IF line_exists( it_requested_calc_elements[ table_line = 'Marks' ] ).
      APPEND 'Marks' TO et_requested_orig_elements.
      APPEND 'TotMarks' TO et_requested_orig_elements.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
