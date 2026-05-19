CLASS zcl_zce_fininv_taxitem_qry DEFINITION
  PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
ENDCLASS.

CLASS zcl_zce_fininv_taxitem_qry IMPLEMENTATION.
  METHOD if_rap_query_provider~select.

    "Result table type is generated from the custom entity name in ADT.
    DATA lt_result TYPE STANDARD TABLE OF zce_fininvoicetaxitemfdp WITH EMPTY KEY.

    "Build SQL WHERE from OData filter (simple approach). You can enhance for paging/sorting.
    DATA(lv_where) = io_request->get_filter( )->get_as_sql_string( ).

    SELECT
      CompanyCode,
      AccountingDocument,
      FiscalYear,
      TaxCode,
      GLAccount,
      CompanyCodeCurrency,
      SUM( TaxBaseAmountInCoCodeCrcy ) AS TaxBaseAmountInCoCodeCrcy,
      SUM( TaxAmountInCoCodeCrcy )     AS TaxAmountInCoCodeCrcy
      FROM I_OperationalAcctgDocItem
      WHERE (lv_where)
      GROUP BY CompanyCode, AccountingDocument, FiscalYear, TaxCode, GLAccount, CompanyCodeCurrency
      INTO CORRESPONDING FIELDS OF TABLE @lt_result.

    io_response->set_data( lt_result ).

    IF io_request->is_total_numb_of_rec_requested( ).
      io_response->set_total_number_of_records( lines( lt_result ) ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
