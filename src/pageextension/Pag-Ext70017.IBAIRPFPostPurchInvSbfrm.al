pageextension 70017 "IBA.IRPF.Post Purch. Inv Sbfrm" extends "Posted Purch. Invoice Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("IBA.IRPF.Sujeto"; Rec."IBA.IRPF.Sujeto")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Lin. retencion"; Rec."IBA.IRPF.Lin. retencion")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                ApplicationArea = All;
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Purch. Inv. Line";
    var p_Handled: Boolean)
    begin
    end;
}
