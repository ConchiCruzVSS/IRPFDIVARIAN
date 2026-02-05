page 70006 "IBA.IRPF.Movs. retencion venta"
{
    ApplicationArea = All;
    Caption = 'Movs. retención venta';
    UsageCategory = Administration;
    Editable = false;
    PageType = List;
    SourceTable = "IBA.IRPF.Mov. retencion venta";
    AdditionalSearchTerms = 'IRPF';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Nº mov."; Rec."No. mov.")
                {
                    ApplicationArea = All;
                }
                field("Nº cliente"; Rec."No. cliente")
                {
                    ApplicationArea = All;
                }
                field("Descripción"; Rec.Descripcion)
                {
                    ApplicationArea = All;
                }
                field("CIF/NIF"; Rec."CIF/NIF")
                {
                    ApplicationArea = All;
                }
                field("Fecha emisión documento"; Rec."Fecha emision documento")
                {
                    ApplicationArea = All;
                }
                field("Fecha registro"; Rec."Fecha registro")
                {
                    ApplicationArea = All;
                }
                field("Nº documento"; Rec."No. documento")
                {
                    ApplicationArea = All;
                }
                field("Importe factura"; Rec."Importe factura")
                {
                    ApplicationArea = All;
                }
                field("Base retención"; Rec."Base retencion")
                {
                    ApplicationArea = All;
                }
                field("% Retencion"; Rec."% retencion")
                {
                    ApplicationArea = All;
                }
                field("Tipo de Perceptor"; Rec."Tipo de Perceptor")
                {
                    ApplicationArea = All;
                }
                field("Clave de Percepcion"; Rec."Clave de Percepcion")
                {
                    ApplicationArea = All;
                }
                field("Importe retención"; Rec."Importe retencion")
                {
                    ApplicationArea = All;
                }
                field("Cta. retención"; Rec."Cta. retencion")
                {
                    ApplicationArea = All;
                }
                field("C.P."; Rec."C.P.")
                {
                    ApplicationArea = All;
                }
                field("Nº asiento"; Rec."No. asiento")
                {
                    ApplicationArea = All;
                }
                field("Cód. origen"; Rec."Cod. origen")
                {
                    ApplicationArea = All;
                }
                field("Cód. divisa"; Rec."Cod. divisa")
                {
                    ApplicationArea = All;
                }
                field("Subclave percepcion"; Rec."Subclave percepcion")
                {
                    ApplicationArea = All;
                }
                field("Tipo persona"; Rec."Tipo persona")
                {
                    ApplicationArea = All;
                }
                field("Modo de percepcion M111-180"; Rec."Modo de percepcion M111-180")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action("&Navegar")
            {
                ApplicationArea = All;
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction();
                begin
                    Rec.Navigate;
                end;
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "IBA.IRPF.Mov. retencion venta";
    var p_Handled: Boolean)
    begin
    end;
}
