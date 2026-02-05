pageextension 70008 "IBA.IRPF.Purch. Inv. Subform" extends "Purch. Invoice Subform"
{
    layout
    {
        addlast(PurchDetailLine)
        {
            field("IBA.IRPF.Tipo perceptor"; Rec."IBA.IRPF.Tipo perceptor")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Clave percepcion"; Rec."IBA.IRPF.Clave percepcion")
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
            field("IBA.IRPF.Sujeto IRPF"; Rec."IBA.IRPF.Sujeto")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Subclave percepcion"; Rec."IBA.IRPF.Subclave percepcion")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Epigrafes modelo 111"; Rec."IBA.IRPF.Epigrafes modelo 111")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Modo de percepcion M111-180"; Rec."IBA.IRPF.Modo perc. M111-180")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                Editable = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.No. inmueble proveedor "; Rec."IBA.IRPF.No inmueble proveedor")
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
        //addafter("&Line")//comentado SGP publicacion AppSource
        addlast("&Line") //SGP
        {
            action("IBA.IRPF.Insertar lin. retencion")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
                Caption = 'Insertar lín. retención';
                Image = InsertAccount;
#pragma warning disable AL0729
                Promoted = true;
                PromotedCategory = Process;
#pragma warning restore AL0729
                trigger OnAction()
                begin
                    Rec."IBA.IRPF.CrearAutoLinRetencion"(Rec);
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Purchase Line";
    var p_Handled: Boolean)
    begin
    end;

    PROCEDURE "IBA.IRPF.CrearLinRetencion"();
    BEGIN
        Rec."IBA.IRPF.CrearAutoLinRetencion"(Rec);
    END;
}
