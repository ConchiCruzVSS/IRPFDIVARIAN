pageextension 70004 "IBA.IRPF.G/L Registers" extends "G/L Registers"
{
    layout
    {
    }
    actions
    {
        addlast(navigation)
        {
            action("IBA.IRPF.Movs. &retencion")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
                Caption = 'Movs. &retención';
                Image = Entries;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = codeunit "IBA.IRPF.Reg. C/G-Mov. ret.";
            }
        }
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "G/L Register";
    var p_Handled: Boolean)
    begin
    end;
}
