tableextension 70003 "IBA.IRPF.G/L Account" extends "G/L Account"
{
    fields
    {
        field(70000; "IBA.IRPF.Retencion compra"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Retención compra';
            Description = 'IRPF';

            trigger OnValidate();
            begin
                //I - IRPF
                if "IBA.IRPF.Retencion venta" then ERROR(TXTIBER0001);
                //F - IRPF
            end;
        }
        field(70001; "IBA.IRPF.Retencion venta"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Retención venta';
            Description = 'IRPF';

            trigger OnValidate();
            begin
                //I - IRPF
                if "IBA.IRPF.Retencion compra" then ERROR(TXTIBER0002);
                //F - IRPF
            end;
        }
    }
    procedure "IBA.IRPF.InvoiceDiscountAllowed_ext"(GLAccNo: Code[20]): Boolean;
    var
        GLAccount_ext: Record "G/L Account";
    begin
        IF GLAccount_ext.GET(GLAccNo) THEN EXIT(GLAccount_ext."Ignore Discounts");
    end;
    //Unsupported feature: PropertyChange. Please convert manually.
    var
        TXTIBER0001: Label 'Para marcar este campo Retención venta no debe estar marcado';
        TXTIBER0002: Label 'Para marcar este campo Retención compra no debe estar marcado';
}
