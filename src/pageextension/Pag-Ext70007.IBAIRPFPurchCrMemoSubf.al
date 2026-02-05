pageextension 70007 "IBA.IRPF.Purch. Cr. Memo Subf" extends "Purch. Cr. Memo Subform"
{
    layout
    {
        addlast(Control1)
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
            field("IBA.IRPF.Subclave percepcion"; Rec."IBA.IRPF.Subclave percepcion")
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

    PROCEDURE "IBA.IRPF.CrearLinRetencion"();
    BEGIN
        Rec."IBA.IRPF.CrearAutoLinRetencion"(Rec);
    END;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Purchase Line";
    var p_Handled: Boolean)
    begin
    end;
}
