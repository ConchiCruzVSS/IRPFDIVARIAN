pageextension 70006 "IBA.IRPF.Posted Purchase Inv" extends "Posted Purchase Invoice"
{
    layout
    {
        addlast(content)
        {
            group("IBA.IRPF.IRPF")
            {
                Caption = 'IRPF';

                field("IBA.IRPF.Certif. no residente entregado"; Rec."IBA.IRPF.Cert. no res. entreg")
                {
                    Visible = (Not Handled);
                    Enabled = (not Handled);
                    Editable = (not Handled);
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Fecha validez Cert. no resi."; Rec."IBA.IRPF.Fecha valid. Cer no r")
                {
                    Visible = (Not Handled);
                    Enabled = (not Handled);
                    Editable = (not Handled);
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Purch. Inv. Header";
    var p_Handled: Boolean)
    begin
    end;
}
