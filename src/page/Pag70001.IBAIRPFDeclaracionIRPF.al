page 70001 "IBA.IRPF.Declaracion IRPF"
{
    ApplicationArea = All;
    Caption = 'Declaración 111-190';
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "IBA.IRPF.Declaracion 190";
    AdditionalSearchTerms = 'IRPF';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Fecha presentacion"; Rec."Fecha presentacion")
                {
                    ApplicationArea = All;
                }
                field(Ejercicio; Rec.Ejercicio)
                {
                    ApplicationArea = All;
                }
                field("NIF Perceptor"; Rec."NIF Perceptor")
                {
                    ApplicationArea = All;
                }
                field("Cod. proveedor"; Rec."Cod. proveedor")
                {
                    ApplicationArea = All;
                }
                field("NIF Retenedor"; Rec."NIF Retenedor")
                {
                    ApplicationArea = All;
                }
                field("NIF Representante legal"; Rec."NIF Representante legal")
                {
                    ApplicationArea = All;
                }
                field("Apellidos y nombre"; Rec."Apellidos y nombre")
                {
                    ApplicationArea = All;
                }
                field("Tipo perceptor"; Rec."Tipo perceptor")
                {
                    ApplicationArea = All;
                }
                field("Clave percepcion"; Rec."Clave percepcion")
                {
                    ApplicationArea = All;
                }
                field(Subclave; Rec.Subclave)
                {
                    ApplicationArea = All;
                }
                field("Percepcion integra"; Rec."Percepcion integra")
                {
                    ApplicationArea = All;
                }
                field("% Retencion"; Rec."% Retencion")
                {
                    ApplicationArea = All;
                }
                field("Retenciones practicadas"; Rec."Retenciones practicadas")
                {
                    ApplicationArea = All;
                }
                field("% Retencion recursos"; Rec."% Retencion recursos")
                {
                    ApplicationArea = All;
                }
                field("Epigrafes modelo 111"; Rec."Epigrafes modelo 111")
                {
                    ApplicationArea = All;
                }
                field("Modo de percepcion M111-190"; Rec."Modo de percepcion M111-190")
                {
                    ApplicationArea = All;
                }
                field("Tipo movimiento"; Rec."Tipo movimiento")
                {
                    ApplicationArea = All;
                }
                field("Ceuta o Melilla"; Rec."Ceuta o Melilla")
                {
                    ApplicationArea = All;
                }
                field("Cod. provincia"; Rec."Cod. provincia")
                {
                    ApplicationArea = All;
                }
                field("Seguridad social"; Rec."Seguridad social")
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
            action("Generar declaración 111 y 190")
            {
                ApplicationArea = All;
                Caption = 'Generar declaración para 111 y 190';
                Image = SaveasStandardJournal;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction();
                begin
                    REPORT.RUNMODAL(REPORT::"IBA.IRPF.Generar decl IRPF", true, false);
                    CurrPage.UPDATE(false);
                end;
            }
            action("Certificado de retenciones")
            {
                ApplicationArea = All;
                Visible = false;
                Image = Report2;
                Promoted = true;
                PromotedCategory = Report;

                trigger OnAction();
                var
                    w_recAux: Record "IBA.IRPF.Declaracion 190";
                begin
                    w_recAux.RESET;
                    w_recAux.SETRANGE(w_recAux.Ejercicio, Rec.Ejercicio);
                    w_recAux.SETRANGE("NIF Perceptor", Rec."NIF Perceptor");
                    w_recAux.SETRANGE("Cod. proveedor", Rec."Cod. proveedor");
                    REPORT.RUNMODAL(REPORT::"IBA.IRPF.Certificado ret", true, false, w_recAux);
                end;
            }
            /*
                  action("&Generar etiquetas desde 190")
                  {
                      Visible = false;

                      trigger OnAction();
                      begin

                          w_recProv.CLEARMARKS;
                          w_recMov190.RESET;
                          w_recMov190.COPYFILTERS(Rec);
                          if w_recMov190.FIND('-') then
                              repeat
                                  if w_recProv.GET(w_recMov190."Cod. proveedor") then
                                      w_recProv.MARK(true);
                              until w_recMov190.NEXT = 0;

                          w_recProv.MARKEDONLY(true);
                          w_recProv.FIND('-');
                          REPORT.RUNMODAL(310, true, false, w_recProv);
                      end;
                  }
                  */
            action("Generar fichero 190")
            {
                ApplicationArea = All;
                Caption = 'Generar fichero mod. 190';
                Image = SaveasStandardJournal;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                RunObject = Report "IBA.IRPF.Generar fichero 190";
            }
            action("Generar fichero 111 v1.8")
            {
                ApplicationArea = All;
                Caption = 'Generar fichero mod. 111';
                Image = InsertAccount;
                PromotedIsBig = true;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction();
                begin
                    REPORT.RUNMODAL(REPORT::"IBA.IRPF.Generar fich 111 v1.8", true, false);
                    CurrPage.UPDATE(false);
                end;
            }
        }
        area(reporting)
        {
            action("Detalle IRPF")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                RunObject = Report "IBA.IRPF.Detalle IRPF";
            }
        }
    }
    var
        w_recProv: Record Vendor;
        w_recMov190: Record "IBA.IRPF.Declaracion 190";
        Handled: Boolean;

    trigger OnOpenPage()
    begin
        "IBA.IRPF.OnBeforeShowFields"(Rec, Handled);
        /*if Handled then begin
                  Error('');
              end;*/
    end;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "IBA.IRPF.Declaracion 190";
    var p_Handled: Boolean)
    begin
    end;
}
