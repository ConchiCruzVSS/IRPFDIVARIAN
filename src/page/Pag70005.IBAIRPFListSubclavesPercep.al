page 70005 "IBA.IRPF.List Subclaves Percep"
{
    Caption = 'Subclaves de Percepción';
    PageType = List;
    SourceTable = "IBA.IRPF.Subclaves Percepcion";
    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tipo de Perceptor"; Rec."Tipo de Perceptor")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("Clave percepcion"; Rec."Clave percepcion")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field(Codigo; Rec.Codigo)
                {
                    ApplicationArea = All;
                }
                field(Descripcion; Rec.Descripcion)
                {
                    ApplicationArea = All;
                }
                field("% Retencion"; Rec."% Retencion")
                {
                    ApplicationArea = All;
                }
                field("% Retención venta"; Rec."% Retencion venta")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Obliga. rellenar Seg. Social"; Rec."Obliga. rellenar Seg. Social")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        Handled: Boolean;

    trigger OnOpenPage()
    begin
        "IBA.IRPF.OnBeforeShowFields"(Rec, Handled);
        /*if Handled then begin
                  Error('');
              end;*/
    end;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "IBA.IRPF.Subclaves Percepcion";
    var p_Handled: Boolean)
    begin
    end;
}
