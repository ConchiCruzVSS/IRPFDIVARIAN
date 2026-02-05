page 70004 "IBA.IRPF.Lista Tipos Perceptor"
{
    ApplicationArea = All;
    Caption = 'Tipos de Perceptor';
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "IBA.IRPF.Tipo de Perceptor";
    AdditionalSearchTerms = 'IRPF';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Código"; Rec.Codigo)
                {
                    ApplicationArea = All;
                }
                field("Descripción"; Rec.Descripcion)
                {
                    ApplicationArea = All;
                }
                field("Requiere subclave"; Rec."Requiere subclave")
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "IBA.IRPF.Tipo de Perceptor";
    var p_Handled: Boolean)
    begin
    end;
}
