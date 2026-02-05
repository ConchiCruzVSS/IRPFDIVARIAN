pageextension 70002 "IBA.IRPF.General Journal" extends "General Journal"
{
    layout
    {
        addlast(Control1)
        {
            field("IBA.IRPF.Country/Region Code"; Rec."Country/Region Code")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Tipo perceptor"; Rec."IBA.IRPF.Tipo perceptor")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Clave percepcion"; Rec."IBA.IRPF.Clave percepcion")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Base retencion"; Rec."IBA.IRPF.Base retencion")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.C.P."; Rec."IBA.IRPF.C.P.")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Sujeto"; Rec."IBA.IRPF.Sujeto")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Lin. retencion"; Rec."IBA.IRPF.Lin. retencion")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Subclave percepcion"; Rec."IBA.IRPF.Subclave percepcion")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Seguridad social"; Rec."IBA.IRPF.Seguridad social")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Tipo ficha 111"; Rec."IBA.IRPF.Tipo ficha 111")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Perceptor"; Rec."IBA.IRPF.Percepto")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Epigrafes modelo 111"; Rec."IBA.IRPF.Epigrafes modelo 111")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Modo de percepcion M111-180"; Rec."IBA.IRPF.Modo perc. M111-180")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Retencion recursos"; Rec."IBA.IRPF.Retencion recursos")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
            field("IBA.IRPF.Payment Method Code"; Rec."Payment Method Code")
            {
                Visible = (Not Handled);
                Editable = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
            }
        }
    }
    actions
    {
    }
    /*actions
      {
          addlast("&Line")
          {
              action("IBA.IRPF.Insertar lin. retencion")
              {
                  ApplicationArea = All;
                  Caption = 'Insertar lín. retención';
                  Image = InsertAccount;
                  Promoted = true;
                  PromotedCategory = Process;

                  trigger OnAction()
                  begin
                      Rec."IBA.IRPF.CrearAutoLinRetencion"(Rec);
                  end;
              }
          }
      }*/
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Gen. Journal Line";
    var p_Handled: Boolean)
    begin
    end;
}
