pageextension 70009 "IBA.IRPF.Purchase Credit Memo" extends "Purchase Credit Memo"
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

                field("IBA.IRPF.Tipo perceptor"; Rec."IBA.IRPF.Tipo perceptor")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Clave percepcion"; Rec."IBA.IRPF.Clave percepcion")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Subclave percepcion"; Rec."IBA.IRPF.Subclave percepcion")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addlast(processing)
        {
            action("IBA.IRPF.Insertar lin. retención")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
                Caption = 'Insertar lín. retención';
                Image = InsertAccount;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CurrPage.PurchLines.PAGE."IBA.IRPF.CrearLinRetencion";
                end;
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Purchase Header";
    var p_Handled: Boolean)
    begin
    end;
}
