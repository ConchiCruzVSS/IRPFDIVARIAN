pageextension 70016 "IBA.IRPF.Vendor Card" extends "Vendor Card"
{
    PromotedActionCategories = 'Nuevo,Procesar,Informar,Aprobar,Solicitar aprobación,Nuevo documento,Navegar,Documentos entrantes';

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
                field("IBA.IRPF.Epigrafes modelo 111"; Rec."IBA.IRPF.Epigrafes modelo 111")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Modo de percepcion M111-180"; Rec."IBA.IRPF.Modo percep. M111-180")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.No. inmueble M180"; Rec."IBA.IRPF.No. inmueble M180")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Ceuta o Melilla"; Rec."IBA.IRPF.Ceuta o Melilla")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.No residente"; Rec."IBA.IRPF.No residente")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Certif. no residente entregado"; Rec."IBA.IRPF.Certif. no res. entr.")
                {
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Fecha validez Cert. no resi."; Rec."IBA.IRPF.Fecha valid. Cr.no r.")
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
            action("IBA.IRPF.Inmuebles proveedor")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
                Caption = 'Inmuebles proveedor';
                Image = List;
                RunObject = page "IBA.IRPF.Inmuebles proveedor";
                RunPageLink = "Cod. proveedor" = field("No.");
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record Vendor;
    var p_Handled: Boolean)
    begin
    end;
}
