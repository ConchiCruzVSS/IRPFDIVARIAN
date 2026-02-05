codeunit 70001 "IBA.IRPF.Eventos"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Sell-to Customer No.', true, true)]
    local procedure AsignarCampos(var Rec: Record "Sales Header";
    var xRec: Record "Sales Header";
    CurrFieldNo: Integer);
    begin
        cdt_GetCust_ext(Rec."Sell-to Customer No.", Rec);
        IF Rec."Document Type" IN [Rec."Document Type"::Order, Rec."Document Type"::Invoice, Rec."Document Type"::"Credit Memo"] THEN BEGIN
            Rec."IBA.IRPF.Tipo perceptor" := Cust_cod."IBA.IRPF.Tipo de Perceptor";
            Rec."IBA.IRPF.Clave percepcion" := Cust_cod."IBA.IRPF.Clave de Percepcion";
            Rec."IBA.IRPF.Subclave percepcion" := Cust_cod."IBA.IRPF.Subclave percepcion";
        END;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'No.', true, true)]
    local procedure SetLineRetencionToFalseSL(var Rec: Record "Sales Line";
    var xRec: Record "Sales Line";
    CurrFieldNo: Integer);
    var
        locSalesHeader: Record "Sales Header";
    begin
        Rec."IBA.IRPF.Lin. retencion" := false;
        locSalesHeader.get(rec."Document Type", Rec."Document No.");
        IF (locSalesHeader."IBA.IRPF.Tipo perceptor" <> '') AND (locSalesHeader."IBA.IRPF.Clave percepcion" <> '') THEN Rec."IBA.IRPF.Sujeto IRPF" := TRUE;
    end;
    /*[EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInsertEvent', '', true, true)]
      local procedure SetSujetoIRPFToTrueSales(var Rec: Record "Sales Line"; RunTrigger: Boolean)
      var
          SalesHeader_ext: Record "Sales Header";
      begin
          //Rec."IBA.IRPF.GetSalesHeader_ext"();
          if SalesHeader_ext.get(Rec."Document Type", Rec."Document No.") then begin
              IF (SalesHeader_ext."IBA.IRPF.Tipo perceptor" <> '') AND (SalesHeader_ext."IBA.IRPF.Clave percepcion" <> '') THEN begin
                  if not Rec."IBA.IRPF.Lin. retencion" then begin
                      Rec."IBA.IRPF.Sujeto IRPF" := TRUE;
                      IF Rec.Modify(true) THEN;
                  end else begin
                      Rec."IBA.IRPF.Sujeto IRPF" := false;
                      IF Rec.Modify(true) THEN;
                  end;
              end;
          end;
      end;*/
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Buy-from Vendor No.', true, true)]
    local procedure AsignarCamposIRPF(CurrFieldNo: Integer;
    var Rec: Record "Purchase Header";
    var xRec: Record "Purchase Header");
    var
        Vend: Record Vendor;
    begin
        if Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Invoice, Rec."Document Type"::"Credit Memo"] then begin
            Rec.TestField("Buy-from Vendor No.");
            Vend.Get(Rec."Buy-from Vendor No.");
            Rec."IBA.IRPF.Tipo perceptor" := Vend."IBA.IRPF.Tipo de Perceptor";
            Rec."IBA.IRPF.Clave percepcion" := Vend."IBA.IRPF.Clave de Percepcion";
            Rec."IBA.IRPF.Subclave percepcion" := Vend."IBA.IRPF.Subclave percepcion";
            Rec."IBA.IRPF.Cert. no res. entreg." := Vend."IBA.IRPF.Certif. no res. entr.";
            Rec."IBA.IRPF.Fecha valid. Cer no r" := Vend."IBA.IRPF.Fecha valid. Cr.no r.";
            Rec."IBA.IRPF.Entidad" := Vend."IBA.IRPF.Entidad";
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateEvent', 'No.', true, true)]
    local procedure SetLineRetencionToFalsePL(var Rec: Record "Purchase Line";
    var xRec: Record "Purchase Line";
    CurrFieldNo: Integer)
    var
        PurchHeader_ext: Record "Purchase Header";
        GLAcc: Record "G/L Account";
    begin
        Rec."IBA.IRPF.Lin. retencion" := FALSE;
        PurchHeader_ext.get(Rec."Document Type", Rec."Document No.");
        //ATP - El GET unicamente si el tipo es cuenta. +
        if rec.Type = rec.type::"G/L Account" then //ATP - El GET unicamente si el tipo es cuenta. -
            GLAcc.Get(rec."No.");
        IF (PurchHeader_ext."IBA.IRPF.Tipo perceptor" <> '') AND (PurchHeader_ext."IBA.IRPF.Clave percepcion" <> '') THEN Rec."IBA.IRPF.Sujeto" := TRUE;
        //ATP - Solo el tipo es cuenta. +
        if rec.Type = rec.type::"G/L Account" then //ATP - Solo el tipo es cuenta. -
            IF GLAcc."IBA.IRPF.Retencion compra" THEN Rec."IBA.IRPF.Lin. retencion" := TRUE;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'No.', true, true)]
    local procedure AsignarSujetoIrpf(var Rec: Record "Purchase Line";
    var xRec: Record "Purchase Line";
    CurrFieldNo: Integer);
    var
        PurchHeader_ext: Record "Purchase Header";
    begin
        PurchHeader_ext.get(rec."Document Type", Rec."Document No.");
        IF (PurchHeader_ext."IBA.IRPF.Tipo perceptor" <> '') AND (PurchHeader_ext."IBA.IRPF.Clave percepcion" <> '') THEN Rec."IBA.IRPF.Sujeto" := TRUE;
    end;
    /* [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterInsertEvent', '', true, true)]
       local procedure SetSujeroIRPFToTrue(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
       var
           PurchHeader_ext: Record "Purchase Header";
       begin
           //Rec."IBA.IRPF.GetPurchHeader_ext"();
           if PurchHeader_ext.get(Rec."Document Type", Rec."Document No.") then begin
               IF (PurchHeader_ext."IBA.IRPF.Tipo perceptor" <> '') AND (PurchHeader_ext."IBA.IRPF.Clave percepcion" <> '') THEN begin
                   if Rec.Type <> Rec.Type::" " then begin
                       if not Rec."IBA.IRPF.Lin. retencion" then begin
                           Rec."IBA.IRPF.Sujeto" := TRUE;
                           IF Rec.Modify(true) THEN;
                       end else begin
                           Rec."IBA.IRPF.Sujeto" := false;
                           IF Rec.Modify(true) THEN;
                       end;
                   end;
               end;
           end;
       end;*/
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnBeforeValidateEvent', 'Account No.', true, true)]
    local procedure SetLinretencionToFalseAndRetencionRecursosToZero(var Rec: Record "Gen. Journal Line";
    var xRec: Record "Gen. Journal Line";
    CurrFieldNo: Integer)
    begin
        if xRec."Account No." <> '' then begin
            Rec."IBA.IRPF.Lin. retencion" := false;
            Rec."IBA.IRPF.Retencion recursos" := 0;
            IF Rec.Modify THEN;
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"General Journal", 'OnBeforeActionEvent', 'Post', true, true)]
    local procedure "IBA.IRPF.Comprueba_Ext"(var Rec: Record "Gen. Journal Line")
    begin
        Rec."IBA.IRPF.Comprueba";
    end;

    local procedure cdt_GetCust_ext(CustNo: Code[20];
    SalesHeader: Record "Sales Header");
    begin
        IF NOT ((SalesHeader."Document Type" = SalesHeader."Document Type"::Quote) AND (CustNo = '')) THEN BEGIN
            IF CustNo <> Cust_cod."No." THEN Cust_cod.GET(CustNo);
        END
        ELSE
            CLEAR(Cust_cod);
    end;

    [EventSubscriber(ObjectType::Page, Page::Navigate, 'OnAfterNavigateFindRecords', '', true, true)]
    local procedure OnAfterNavigateFindRecords_ext(DocNoFilter: Text;
    PostingDateFilter: Text;
    var DocumentEntry: Record "Document Entry")
    var
        w_recMovRet: Record "IBA.IRPF.Mov. retencion";
        w_recMovRetVenta: Record "IBA.IRPF.Mov. retencion venta";
        PNavigate: Page Navigate;
    begin
        if w_recMovRet.READPERMISSION then begin
            w_recMovRet.RESET;
            w_recMovRet.SETCURRENTKEY("No. documento", "Fecha registro");
            w_recMovRet.SETFILTER("No. documento", DocNoFilter);
            w_recMovRet.SETFILTER("Fecha registro", PostingDateFilter);
            IF w_recMovRet.FindSet() then begin
                DocumentEntry.INIT;
                DocumentEntry."Entry No." := DocumentEntry."Entry No." + 1;
                DocumentEntry."Table ID" := DATABASE::"IBA.IRPF.Mov. retencion";
                DocumentEntry."Document Type" := DocumentEntry."Document Type"::" ";
                DocumentEntry."Table Name" := COPYSTR(w_recMovRet.TABLECAPTION, 1, MAXSTRLEN(DocumentEntry."Table Name"));
                DocumentEntry."No. of Records" := w_recMovRet.COUNT;
                DocumentEntry.INSERT;
            END;
        end;
        if w_recMovRetVenta.READPERMISSION then begin
            w_recMovRetVenta.RESET;
            w_recMovRetVenta.SETCURRENTKEY("No. documento", "Fecha registro");
            w_recMovRetVenta.SETFILTER("No. documento", DocNoFilter);
            w_recMovRetVenta.SETFILTER("Fecha registro", PostingDateFilter);
            IF w_recMovRetVenta.FindSet() then begin
                DocumentEntry.INIT;
                DocumentEntry."Entry No." := DocumentEntry."Entry No." + 1;
                DocumentEntry."Table ID" := DATABASE::"IBA.IRPF.Mov. retencion venta";
                DocumentEntry."Document Type" := DocumentEntry."Document Type"::" ";
                DocumentEntry."Table Name" := COPYSTR(w_recMovRetVenta.TABLECAPTION, 1, MAXSTRLEN(DocumentEntry."Table Name"));
                DocumentEntry."No. of Records" := w_recMovRetVenta.COUNT;
                DocumentEntry.INSERT;
            END;
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::Navigate, 'OnAfterNavigateShowRecords', '', true, true)]
    local procedure OnAfterNavigateShowRecords_ext(DocNoFilter: Text; ItemTrackingSearch: Boolean; PostingDateFilter: Text; TableID: Integer)

    //  [EventSubscriber(ObjectType::Page, Page::Navigate, 'OnAfterShowRecords', '', true, true)]
    //  local procedure OnAfterNavigateShowRecords_ext(DocNoFilter: Text;ItemTrackingSearch: Boolean;PostingDateFilter: Text;sender: Page Navigate) 
    var
        w_recMovRet: Record "IBA.IRPF.Mov. retencion";
        w_recMovRetVenta: Record "IBA.IRPF.Mov. retencion venta";
        ItemTrackingNavigateMgt: Codeunit "Item Tracking Navigate Mgt.";

    begin
        if ItemTrackingSearch then
            ItemTrackingNavigateMgt.Show(TableID)
        else
            case TableID of
                DATABASE::"IBA.IRPF.Mov. retencion":
                    begin
                        w_recMovRet.SetCurrentKey("No. documento", "Fecha registro");
                        w_recMovRet.SetRange("No. documento", DocNoFilter);
                        w_recMovRet.Setfilter("Fecha registro", PostingDateFilter);
                        PAGE.RUN(PAGE::"IBA.IRPF.Movs. retencion", w_recMovRet);
                    END;
                DATABASE::"IBA.IRPF.Mov. retencion venta":
                    begin
                        w_recMovRetVenta.SetCurrentKey("No. documento", "Fecha registro");
                        w_recMovRetVenta.SetRange("No. documento", DocNoFilter);
                        w_recMovRetVenta.SetFilter("Fecha registro", PostingDateFilter);
                        PAGE.RUN(PAGE::"IBA.IRPF.Movs. retencion venta", w_recMovRetVenta);
                    end;
            end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforeCode', '', true, true)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeCode"(var GenJnlLine: Record "Gen. Journal Line";
    CheckLine: Boolean;
    var IsPosted: Boolean;
    var GLReg: Record "G/L Register")
    var
        Gcu: Codeunit "IBA.IRPF.Reg. C/G-Mov. ret.";
    begin
        IF GenJnlLine."IBA.IRPF.Lin. retencion" THEN Gcu."IBA.IRPF.CompruebaDatos"(GenJnlLine, GlReg);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInitGLEntry', '', true, true)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInitGLEntry"(var GLEntry: Record "G/L Entry";
    GenJournalLine: Record "Gen. Journal Line")
    var
        GlAcc: Record "G/L Account";
        Gcu: Codeunit "IBA.IRPF.Reg. C/G-Mov. ret.";
    begin
        if Glacc.get(GLEntry."G/L Account No.") then
            IF GLAcc."IBA.IRPF.Retencion compra" THEN
                Gcu.CrearRetencion(GenJournalLine, glentry)
            ELSE IF GLAcc."IBA.IRPF.Retencion venta" THEN Gcu.CrearRetencionVenta(GenJournalLine, GLEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnBeforeInsertToSalesLine', '', true, true)]
    local procedure "Copy Document Mgt._OnBeforeInsertToSalesLine"(var ToSalesLine: Record "Sales Line";
    FromSalesLine: Record "Sales Line";
    FromDocType: Option;
    RecalcLines: Boolean;
    var ToSalesHeader: Record "Sales Header";
    DocLineNo: Integer;
    var NextLineNo: Integer)
    begin
        ToSalesLine."IBA.IRPF.Tipo perceptor" := FromSalesLine."IBA.IRPF.Tipo perceptor";
        ToSalesLine."IBA.IRPF.Clave percepcion" := FromSalesLine."IBA.IRPF.Clave percepcion";
        ToSalesLine."IBA.IRPF.Lin. retencion" := FromSalesLine."IBA.IRPF.Lin. retencion";
        ToSalesLine."IBA.IRPF.Sujeto IRPF" := FromSalesLine."IBA.IRPF.Sujeto IRPF";
        ToSalesLine."IBA.IRPF.Subclave percepcion" := FromSalesLine."IBA.IRPF.Subclave percepcion";
        ToSalesLine."IBA.IRPF.Modo percep. M111-180" := FromSalesLine."IBA.IRPF.Modo percep. M111-180";
        ToSalesLine."IBA.IRPF.Epigrafes modelo 111" := FromSalesLine."IBA.IRPF.Epigrafes modelo 111"
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnBeforeInsertToPurchLine', '', true, true)]
    local procedure "Copy Document Mgt._OnBeforeInsertToPurchLine"(var ToPurchLine: Record "Purchase Line";
    FromPurchLine: Record "Purchase Line";
    FromDocType: Option;
    RecalcLines: Boolean;
    var ToPurchHeader: Record "Purchase Header"//IBA NPC Pasar a BC14 DocLineNo: Integer; DocLineNo: Integer;
                                               //IBA NPC Pasar a BC14 DocLineNo: Integer; var NexLineNo: Integer
    )
    begin
        ToPurchLine."IBA.IRPF.Tipo perceptor" := FromPurchLine."IBA.IRPF.Tipo perceptor";
        ToPurchLine."IBA.IRPF.Clave percepcion" := FromPurchLine."IBA.IRPF.Clave percepcion";
        ToPurchLine."IBA.IRPF.Lin. retencion" := FromPurchLine."IBA.IRPF.Lin. retencion";
        ToPurchLine."IBA.IRPF.Sujeto" := FromPurchLine."IBA.IRPF.Sujeto";
        ToPurchLine."IBA.IRPF.Subclave percepcion" := FromPurchLine."IBA.IRPF.Subclave percepcion";
        ToPurchLine."IBA.IRPF.Modo perc. M111-180" := FromPurchLine."IBA.IRPF.Modo perc. M111-180";
        ToPurchLine."IBA.IRPF.Epigrafes modelo 111" := FromPurchLine."IBA.IRPF.Epigrafes modelo 111";
        ToPurchLine."IBA.IRPF.No inmueble proveedor" := FromPurchLine."IBA.IRPF.No inmueble proveedor";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", 'OnAfterConfirmPost', '', true, true)]
    local procedure "Sales-Post (Yes/No)_OnAfterConfirmPost"(var SalesHeader: Record "Sales Header")
    var
        w_recLinVenta: Record "Sales Line";
        TxtIBER001: Label 'El cliente Nº %1 tiene retenciones.\¿Desea continuar?';
        TxtIBER002: Label 'Operación cancelada.';
    begin
        IF (SalesHeader."IBA.IRPF.Clave percepcion" <> '') AND (SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice) THEN BEGIN
            w_recLinVenta.RESET;
            w_recLinVenta.SETCURRENTKEY("Document Type", "Document No.");
            w_recLinVenta.SETRANGE("Document Type", SalesHeader."Document Type");
            w_recLinVenta.SETRANGE("Document No.", SalesHeader."No.");
            w_recLinVenta.SETRANGE("IBA.IRPF.Lin. retencion", TRUE);
            IF NOT w_recLinVenta.FindFirst() THEN BEGIN
                IF NOT CONFIRM(TxtIBER001, FALSE, SalesHeader."Bill-to Customer No.") THEN ERROR(TxtIBER002);
            END;
        END;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostPurchaseDoc', '', true, true)]
    local procedure "Purch.-Post_OnBeforePostPurchaseDoc"(var PurchaseHeader: Record "Purchase Header";
    PreviewMode: Boolean;
    CommitIsSupressed: Boolean;
    var HideProgressWindow: Boolean)
    var
        Gcu: Codeunit "IBA.IRPF.Reg. C/G-Mov. ret.";
    begin
        Gcu."IBA.IRPF.CompruebaM111"(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterCheckAndUpdate', '', true, true)]
    local procedure "Purch.-Post_OnAfterCheckAndUpdate"(var PurchaseHeader: Record "Purchase Header";
    CommitIsSuppressed: Boolean;
    PreviewMode: Boolean)
    var
        Vend: Record Vendor;
        TxtIBER001: Label 'Certificado expirado, se aplicará  la retención fiscal máxima de forma irreversible. ¿Confirma que desea registrar la factura de compra?';
        Text1100011: Label 'El proceso de registro ha sido cancelado por el usuario.';
    begin
        Vend.GET(PurchaseHeader."Buy-from Vendor No.");
        IF Vend."IBA.IRPF.No residente" THEN IF NOT (PurchaseHeader."Due Date" < PurchaseHeader."IBA.IRPF.Fecha valid. Cer no r") THEN IF NOT CONFIRM(TxtIBER001) THEN ERROR(Text1100011);
    end;



    //WARNING CU25
    // [EventSubscriber(ObjectType::Table, Database::"Invoice Posting Buffer", 'OnAfterInvPostBufferPreparePurchase', '', true, true)]
    // local procedure "Invoice Post. Buffer_OnAfterInvPostBufferPreparePurchase"(var PurchaseLine: Record "Purchase Line";
    // var InvoicePostBuffer: Record "Invoice Posting Buffer")
    // begin
    //     InvoicePostBuffer."IBA.IRPF.Tipo perceptor" := PurchaseLine."IBA.IRPF.Tipo perceptor";
    //     InvoicePostBuffer."IBA.IRPF.Clave percepcion" := PurchaseLine."IBA.IRPF.Clave percepcion";
    //     InvoicePostBuffer."IBA.IRPF.Lin. retencion" := PurchaseLine."IBA.IRPF.Lin. retencion";
    //     InvoicePostBuffer."IBA.IRPF.Subclave percepcion" := PurchaseLine."IBA.IRPF.Subclave percepcion";
    //     InvoicePostBuffer."IBA.IRPF.Modo perc. M111-180" := PurchaseLine."IBA.IRPF.Modo perc. M111-180";
    //     InvoicePostBuffer."IBA.IRPF.Epigrafes modelo 111" := PurchaseLine."IBA.IRPF.Epigrafes modelo 111";
    // end;

    //[EventSubscriber(ObjectType::Table, Database::"Invoice Posting Buffer", 'OnAfterPreparePurchase', '', true, true)] //-RMRC WARNING CU27
    [EventSubscriber(ObjectType::Codeunit, codeunit::"Purch. Post Invoice Events", OnAfterPrepareInvoicePostingBuffer, '', true, true)]
    local procedure "InvoicePostingBuffer_OnAfterPreparePurchase"(var PurchaseLine: Record "Purchase Line"; var InvoicePostingBuffer: Record "Invoice Posting Buffer" temporary)
    var
    begin
        InvoicePostingBuffer."IBA.IRPF.Tipo perceptor" := PurchaseLine."IBA.IRPF.Tipo perceptor";
        InvoicePostingBuffer."IBA.IRPF.Clave percepcion" := PurchaseLine."IBA.IRPF.Clave percepcion";
        InvoicePostingBuffer."IBA.IRPF.Lin. retencion" := PurchaseLine."IBA.IRPF.Lin. retencion";
        InvoicePostingBuffer."IBA.IRPF.Subclave percepcion" := PurchaseLine."IBA.IRPF.Subclave percepcion";
        InvoicePostingBuffer."IBA.IRPF.Modo perc. M111-180" := PurchaseLine."IBA.IRPF.Modo perc. M111-180";
        InvoicePostingBuffer."IBA.IRPF.Epigrafes modelo 111" := PurchaseLine."IBA.IRPF.Epigrafes modelo 111";
    end;

    //warning cu25
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post",OnBeforePostInvPostBuffer, '', true, true)]
    // //[EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Post invoice events",OnPostLinesOnBeforeGenJnlLinePost, '', true, true)]
    // local procedure "Purch.-Post_OnBeforePostInvPostBuffer"(var GenJnlLine: Record "Gen. Journal Line";
    // var InvoicePostBuffer: Record "Invoice Post. Buffer";
    // var PurchHeader: Record "Purchase Header";
    // var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
    // PreviewMode: Boolean;
    // CommitIsSupressed: Boolean)
    // begin
    //     GenJnlLine."IBA.IRPF.Tipo perceptor" := InvoicePostBuffer."IBA.IRPF.Tipo perceptor";
    //     GenJnlLine."IBA.IRPF.Clave percepcion" := InvoicePostBuffer."IBA.IRPF.Clave percepcion";
    //     GenJnlLine."IBA.IRPF.Lin. retencion" := InvoicePostBuffer."IBA.IRPF.Lin. retencion";
    //     GenJnlLine."IBA.IRPF.Subclave percepcion" := InvoicePostBuffer."IBA.IRPF.Subclave percepcion";
    //     GenJnlLine."IBA.IRPF.Modo perc. M111-180" := InvoicePostBuffer."IBA.IRPF.Modo perc. M111-180";
    //     GenJnlLine."IBA.IRPF.Epigrafes modelo 111" := InvoicePostBuffer."IBA.IRPF.Epigrafes modelo 111";
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Post invoice events", 'OnPostLinesOnBeforeGenJnlLinePost', '', true, true)]
    local procedure PurchPostinvoiceevents_OnPostLinesOnBeforeGenJnlLinePost(var GenJnlLine: Record "Gen. Journal Line"; PurchHeader: Record "Purchase Header"; TempInvoicePostingBuffer: Record "Invoice Posting Buffer" temporary;
       var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SuppressCommit: Boolean)
    begin
        GenJnlLine."IBA.IRPF.Tipo perceptor" := TempInvoicePostingBuffer."IBA.IRPF.Tipo perceptor";
        GenJnlLine."IBA.IRPF.Clave percepcion" := TempInvoicePostingBuffer."IBA.IRPF.Clave percepcion";
        GenJnlLine."IBA.IRPF.Lin. retencion" := TempInvoicePostingBuffer."IBA.IRPF.Lin. retencion";
        GenJnlLine."IBA.IRPF.Subclave percepcion" := TempInvoicePostingBuffer."IBA.IRPF.Subclave percepcion";
        GenJnlLine."IBA.IRPF.Modo perc. M111-180" := TempInvoicePostingBuffer."IBA.IRPF.Modo perc. M111-180";
        GenJnlLine."IBA.IRPF.Epigrafes modelo 111" := TempInvoicePostingBuffer."IBA.IRPF.Epigrafes modelo 111";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", 'OnAfterConfirmPost', '', true, true)]
    local procedure "Purch.-Post (Yes/No)_OnAfterConfirmPost"(PurchaseHeader: Record "Purchase Header")
    var
        w_recLinCompra: Record "Purchase Line";
        TxtIBER001: Label 'El proveedor Nº %1 tiene retenciones.\¿Desea continuar?';
        TxtIBER002: Label 'Operación cancelada.';
    begin
        IF (PurchaseHeader."IBA.IRPF.Clave percepcion" <> '') AND (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice) THEN BEGIN
            w_recLinCompra.RESET;
            w_recLinCompra.SETCURRENTKEY("Document Type", "Document No.");
            w_recLinCompra.SETRANGE("Document Type", PurchaseHeader."Document Type");
            w_recLinCompra.SETRANGE("Document No.", PurchaseHeader."No.");
            w_recLinCompra.SETRANGE("IBA.IRPF.Lin. retencion", TRUE);
            IF NOT w_recLinCompra.FindFirst() THEN BEGIN
                IF NOT CONFIRM(TxtIBER001, FALSE, PurchaseHeader."Pay-to Vendor No.") THEN ERROR(TxtIBER002);
            END;
        END;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopyPurchInvLine', '', true, true)]
    local procedure TransferIRPFFields(FromPurchInvLine: Record "Purch. Inv. Line";
    ToPurchaseLine: Record "Purchase Line") //IBA NPC Pasar a BC14
    var
        ToPurchaseLineAux: Record "Purchase Line"; //IBA NPC Pasar a BC14
    begin
        //IBA NPC Pasar a BC14
        Clear(ToPurchaseLineAux);
        ToPurchaseLineAux.Reset();
        if ToPurchaseLineAux.Get(ToPurchaseLine."Document Type", ToPurchaseLine."Document No.", ToPurchaseLine."Line No.") then begin
            ToPurchaseLineAux."IBA.IRPF.Sujeto" := FromPurchInvLine."IBA.IRPF.Sujeto";
            ToPurchaseLineAux.Modify();
        end;
    end;

    var
        Cust_cod: Record Customer;
}
