pageextension 70011 "IBA.IRPF.Resource Card" extends "Resource Card"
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

                field("IBA.IRPF.Tipo de Perceptor"; Rec."IBA.IRPF.Tipo de Perceptor")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Clave de Percepcion"; Rec."IBA.IRPF.Clave de Percepcion")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Subclave percepcion"; Rec."IBA.IRPF.Subclave percepcion")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.% Retencion recursos"; Rec."IBA.IRPF.% Retencion recursos")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.No residente"; Rec."IBA.IRPF.No residente")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Epigrafes modelo 111"; Rec."IBA.IRPF.Epigrafes modelo 111")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Modo de percepcion M111-180"; Rec."IBA.IRPF.Modo perc. M111-180")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.VAT Registration No."; Rec."IBA.IRPF.CIF NIF")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addlast(navigation)
        {
            action("IBA.IRPF.Datos adicionales 190")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
                Caption = 'Datos adicionales Mod. 190';
                Image = Card;
                //Enabled = true;
                RunObject = Page "IBA.IRPF.Datos adicionales 190";
                RunPageLink = Tipo = CONST(Recurso), "No." = FIELD("No.");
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record Resource;
    var p_Handled: Boolean)
    begin
    end;
}
