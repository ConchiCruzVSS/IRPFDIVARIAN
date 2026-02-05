pageextension 70001 "IBA.IRPF.Customer Card" extends "Customer Card"
{
    PromotedActionCategories = 'Nuevo,Procesar,Informar,Nuevo Documento,Aprobar,Solicitar aprobación,Precios y descuentos,Navegar,Cliente';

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

                field("IBA.IRPF.Tipo de Perceptor"; Rec."IBA.IRPF.Tipo de Perceptor")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Clave de Percepción"; Rec."IBA.IRPF.Clave de Percepcion")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Subclave percepcion"; Rec."IBA.IRPF.Subclave percepcion")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Modo de percepción M111-180"; Rec."IBA.IRPF.Modo percep M111-180")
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record Customer;
    var p_Handled: Boolean)
    begin
    end;
}
