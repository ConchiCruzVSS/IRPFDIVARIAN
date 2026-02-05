page 70007 "IBA.IRPF.Movs. retencion"
{
    ApplicationArea = All;
    Caption = 'Movs. retención';
    UsageCategory = Administration;
    Editable = false;
    PageType = List;
    SourceTable = "IBA.IRPF.Mov. retencion";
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
                field("No. proveedor"; Rec."No. proveedor")
                {
                    ApplicationArea = All;
                }
                field("Cod. recurso"; Rec."Cod. recurso")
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
                field("Importe Factura (DL)"; Rec."Importe Factura (DL)")
                {
                    ApplicationArea = All;
                }
                field("Base retención"; Rec."Base retencion")
                {
                    ApplicationArea = All;
                }
                field("Base retencion (DL)"; Rec."Base retencion (DL)")
                {
                    ApplicationArea = All;
                }
                field("Seguridad social"; Rec."Seguridad social")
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
                field("Subclave percepcion"; Rec."Subclave percepcion")
                {
                    ApplicationArea = All;
                }
                field("Importe retención"; Rec."Importe retencion")
                {
                    ApplicationArea = All;
                }
                field("Importe retencion (DL)"; Rec."Importe retencion (DL)")
                {
                    ApplicationArea = All;
                }
                field("Cta. retención"; Rec."Cta. retencion")
                {
                    ApplicationArea = All;
                }
                field("Epigrafes modelo 111"; Rec."Epigrafes modelo 111")
                {
                    ApplicationArea = All;
                }
                field("Modo de percepcion M111-180"; Rec."Modo de percepcion M111-180")
                {
                    ApplicationArea = All;
                }
                field("Tipo movimiento"; Rec."Tipo movimiento")
                {
                    ApplicationArea = All;
                }
                field("No. inmueble proveedor"; Rec."No. inmueble proveedor")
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "IBA.IRPF.Mov. retencion";
    var p_Handled: Boolean)
    begin
    end;
}
