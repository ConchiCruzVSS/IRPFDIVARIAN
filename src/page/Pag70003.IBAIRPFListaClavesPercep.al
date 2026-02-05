page 70003 "IBA.IRPF.Lista Claves Percep"
{
    ApplicationArea = All;
    Caption = 'Claves de Percepción';
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "IBA.IRPF.Claves de Percepcion";
    AdditionalSearchTerms = 'IRPF';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tipo de Perceptor"; Rec."Tipo de Perceptor")
                {
                    ApplicationArea = All;
                }
                field("Código"; Rec.Codigo)
                {
                    ApplicationArea = All;
                }
                field("Descripción"; Rec.Descripcion)
                {
                    ApplicationArea = All;
                }
                field("% Retencion"; Rec."% Retencion")
                {
                    ApplicationArea = All;
                }
                field("Cta. retención"; Rec."Cta. retencion")
                {
                    ApplicationArea = All;
                }
                field("Cód. país/región"; Rec."Cod. pais/region")
                {
                    ApplicationArea = All;
                }
                field("Certificado N.R. en vigor"; Rec."Certificado N.R. en vigor")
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
                field("Nº inmueble ob. fra. Com. M180"; Rec."N inmueble ob. fra. Com. M180")
                {
                    ApplicationArea = All;
                    Caption = 'Nº inmueble obligatorio fra. Compra M180';
                }
                field("Obliga. tipo Dineraria/Especie"; Rec."Obliga. tipo Dineraria/Especie")
                {
                    ApplicationArea = All;
                    Caption = 'Obligatorio tipo Dineraria/Especie';
                }
                field("Alquiler venta"; Rec."Alquiler venta")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("Cta. retención facturas venta"; Rec."Cta. retencion facturas venta")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("% Retención venta"; Rec."% Retencion venta")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("Obliga. rellenar Seg. Social"; Rec."Obliga. rellenar Seg. Social")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(navigation)
        {
            action(Subclaves)
            {
                ApplicationArea = All;
                Caption = 'Subclaves';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "IBA.IRPF.List Subclaves Percep";
                RunPageLink = "Tipo de Perceptor" = FIELD("Tipo de Perceptor"), "Clave percepcion" = FIELD("Codigo");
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
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "IBA.IRPF.Claves de Percepcion";
    var p_Handled: Boolean)
    begin
    end;
}
