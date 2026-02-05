pageextension 70003 "IBA.IRPF.G/L Account Card" extends "G/L Account Card"
{
    PromotedActionCategories = 'Nuevo,Procesar,Informar,Cuenta,Saldo';

    layout
    {
        addlast(content)
        {
            group("IBA.IRPF.IRPF")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                Caption = 'IRPF';

                field("IBA.IRPF.Retencion compra"; Rec."IBA.IRPF.Retencion compra")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Retencion venta"; Rec."IBA.IRPF.Retencion venta")
                {
                    ApplicationArea = All;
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
    begin
        "IBA.IRPF.OnBeforeShowFields"(Rec, Handled);
    end;

    var
        Handled: Boolean;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "G/L Account";
    var p_Handled: Boolean)
    begin
    end;
}
