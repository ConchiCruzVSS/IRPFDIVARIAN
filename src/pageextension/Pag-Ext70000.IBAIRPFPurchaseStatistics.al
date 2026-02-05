pageextension 70000 "IBA.IRPF.Purchase Statistics" extends "Purchase Statistics"
{
    layout
    {
        addlast(content)
        {
            group("IBA.IRPF.IRPF")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                Caption = 'IRPF';

                field("IBA.IRPF.Importe retenciones"; Rec."IBA.IRPF.Importe retenciones")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.w_decPorRetencion_"; w_decPorRetencion)
                {
                    ApplicationArea = All;
                    Caption = '% IRPF';
                }
                field("IBA.IRPF.TotalDocAmount_"; TotalDocAmount)
                {
                    ApplicationArea = All;
                    Caption = 'Total Factura';
                }
            }
        }
    }
    actions
    {
    }
    trigger OnOpenPage()
    begin
        "IBA.IRPF.OnBeforeShowFields"(Rec, Handled);
    end;

    trigger OnAfterGetRecord()
    var
        TempPurchLine: Record "Purchase Line" temporary;
    begin
        "IBA.IRPF.OnBeforeShowFields"(Rec, Handled);
        if Handled then begin
            exit;
        end;
        CurrPage.CAPTION(STRSUBSTNO(Text000, Rec."Document Type"));
        if PrevNo = Rec."No." then begin
            GetVATSpecification_ext;
            exit;
        end;
        PrevNo := Rec."No.";
        Rec.FILTERGROUP(2);
        Rec.SETRANGE("No.", PrevNo);
        Rec.FILTERGROUP(0);
        CLEAR(PurchLine);
        CLEAR(TotalPurchLine);
        CLEAR(TotalPurchLineLCY);
        CLEAR(PurchPost);
        Rec.CALCFIELDS("IBA.IRPF.Importe retenciones");
        PurchPost.GetPurchLines(Rec, TempPurchLine, 0);
        //TempPurchLine.SETRANGE("IBA.IRPF.Lin. retencion", true);
        //TempPurchLine.DELETEALL;
        //TempPurchLine.SETRANGE("IBA.IRPF.Lin. retencion");
        CLEAR(PurchPost);
        PurchPost.SumPurchLinesTemp(Rec, TempPurchLine, 0, TotalPurchLine, TotalPurchLineLCY, VATAmount, VATAmountText);
        if Rec."Prices Including VAT" then begin
            TotalAmount2 := TotalPurchLine.Amount;
            TotalAmount1 := TotalAmount2 + VATAmount;
            TotalPurchLine."Line Amount" := TotalAmount1 + TotalPurchLine."Inv. Discount Amount"
        end
        else begin
            TotalAmount1 := TotalPurchLine.Amount;
            TotalAmount2 := TotalPurchLine."Amount Including VAT";
        end;
        if Vend.GET(Rec."Pay-to Vendor No.") then
            Vend.CALCFIELDS("Balance (LCY)")
        else
            CLEAR(Vend);
        PurchLine.CalcVATAmountLines(0, Rec, TempPurchLine, TempVATAmountLine);
        TempVATAmountLine.MODIFYALL(Modified, false);
        SetVATSpecification_ext;
        if Rec."Currency Code" <> '' then
            TotRetDL := w_recCambioDivisa.ExchangeAmtLCYToFCY(Rec."Posting Date", Rec."Currency Code", Rec."IBA.IRPF.Importe retenciones", w_recCambioDivisa.ExchangeRate(Rec."Posting Date", Rec."Currency Code"))
        else
            TotRetDL := Rec."IBA.IRPF.Importe retenciones";
        w_recLinCompra.RESET;
        CLEAR(w_decPorRetencion);
        w_recLinCompra.SETRANGE("Document Type", Rec."Document Type");
        w_recLinCompra.SETRANGE("Document No.", Rec."No.");
        w_recLinCompra.SETRANGE("IBA.IRPF.Lin. retencion", true);
        if w_recLinCompra.FindFirst() then w_decPorRetencion := ROUND(w_recLinCompra.Quantity * 100, 1);
        TotalDocAmount := TotalAmount2 - Rec."IBA.IRPF.Importe retenciones";
    END;

    local procedure GetVATSpecification_ext()
    begin
        CurrPage.SubForm.PAGE.GetTempVATAmountLine(TempVATAmountLine);
        IF TempVATAmountLine.GetAnyLineModified THEN UpdateHeaderInfo_ext;
    end;

    local procedure UpdateHeaderInfo_ext()
    var
        CurrExchRate: Record "Currency Exchange Rate";
        UseDate: Date;
    begin
        TotalPurchLine."Inv. Discount Amount" := TempVATAmountLine.GetTotalInvDiscAmount;
        TotalAmount1 := TotalPurchLine."Line Amount" - TotalPurchLine."Inv. Discount Amount";
        VATAmount := TempVATAmountLine.GetTotalVATAmount;
        IF Rec."Prices Including VAT" THEN BEGIN
            TotalAmount1 := TempVATAmountLine.GetTotalAmountInclVAT;
            TotalAmount2 := TotalAmount1 - VATAmount;
            TotalPurchLine."Line Amount" := TotalAmount1 + TotalPurchLine."Inv. Discount Amount";
        END
        ELSE
            TotalAmount2 := TotalAmount1 + VATAmount;
        IF Rec."Prices Including VAT" THEN
            TotalPurchLineLCY.Amount := TotalAmount2
        ELSE
            TotalPurchLineLCY.Amount := TotalAmount1;
        IF Rec."Currency Code" <> '' THEN BEGIN
            IF (Rec."Document Type" IN [Rec."Document Type"::"Blanket Order", Rec."Document Type"::Quote]) AND (Rec."Posting Date" = 0D) THEN
                UseDate := WORKDATE
            ELSE
                UseDate := Rec."Posting Date";
            TotalPurchLineLCY.Amount := CurrExchRate.ExchangeAmtFCYToLCY(UseDate, Rec."Currency Code", TotalPurchLineLCY.Amount, Rec."Currency Factor");
        END;
    end;

    local procedure SetVATSpecification_ext()
    begin
        PurchSetup.GET;
        AllowInvDisc := NOT (PurchSetup."Calc. Inv. Discount" AND VendInvDiscRecExists_ext(Rec."Invoice Disc. Code"));
        AllowVATDifference := PurchSetup."Allow VAT Difference" AND NOT (Rec."Document Type" IN [Rec."Document Type"::Quote, Rec."Document Type"::"Blanket Order"]);
        CurrPage.SubForm.PAGE.SetTempVATAmountLine(TempVATAmountLine);
        CurrPage.SubForm.PAGE.InitGlobals(Rec."Currency Code", AllowVATDifference, AllowVATDifference, Rec."Prices Including VAT", AllowInvDisc, Rec."VAT Base Discount %");
    end;

    local procedure VendInvDiscRecExists_ext(InvDiscCode: Code[20]): Boolean
    var
        VendInvDisc: Record "Vendor Invoice Disc.";
    begin
        VendInvDisc.SETRANGE(Code, InvDiscCode);
        EXIT(VendInvDisc.FINDFIRST);
    end;

    var
        Handled: Boolean;
        PrevNo: Code[20];
        PurchLine: Record "Purchase Line";
        PurchPost: Codeunit "Purch.-Post";
        TotalPurchLine: Record "Purchase Line";
        TotalPurchLineLCY: Record "Purchase Line";
        VATAmount: Decimal;
        VATAmountText: Text[30];
        TotalAmount1: Decimal;
        TotalAmount2: Decimal;
        Vend: Record Vendor;
#pragma warning disable AL0432
        TempVATAmountLine: Record "VAT Amount Line" temporary;
#pragma warning restore AL0432
        TotRetDL: Decimal;
        w_recCambioDivisa: Record "Currency Exchange Rate";
        w_recLinCompra: Record "Purchase Line";
        w_decPorRetencion: Decimal;
        TotalDocAmount: Decimal;
        AllowInvDisc: Boolean;
        AllowVATDifference: Boolean;
        PurchSetup: Record "Purchases & Payables Setup";
        Text000: Label 'Estadísticas %1 compras';

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Purchase Header";
    var p_Handled: Boolean)
    begin
    end;
}
