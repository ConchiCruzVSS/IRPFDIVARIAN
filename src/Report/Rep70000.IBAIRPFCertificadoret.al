report 70000 "IBA.IRPF.Certificado ret"
{
    ApplicationArea = All;
    Caption = 'Certificado retenciones';
    DefaultLayout = RDLC;
    RDLCLayout = './src/Report/RDLC/IBA.IRPF.Certificado retenciones.rdl';
    UsageCategory = ReportsAndAnalysis;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem("Declaración 111-190 IRPF";
        "IBA.IRPF.Declaracion 190")
        {
            column(ejercicio;
            Ejercicio)
            {
            }
            column(NIF_Perceptor;
            "NIF Perceptor")
            {
            }
            column(Apellidos_nombre;
            "Apellidos y nombre")
            {
            }
            column(Provincia;
            Provincia)
            {
            }
            column(w_NIF;
            w_NIF)
            {
            }
            column(W_NOMBRE;
            W_NOMBRE)
            {
            }
            column(W_CALLE;
            W_CALLE)
            {
            }
            column(W_DIRECCION;
            W_DIRECCION)
            {
            }
            column("W_Número";
            W_Número)
            {
            }
            column(w_Municipio;
            w_Municipio)
            {
            }
            column(w_CP;
            w_CP)
            {
            }
            column(Retenciones_practicadas;
            "Retenciones practicadas")
            {
            }
            column(Percepcion_integra;
            "Percepcion integra")
            {
            }
            column(Fecha1;
            Format(W_FECHA, 18, '<Month text> de <Year4>'))
            {
            }
            column(Fecha2;
            Format(WorkDate, 25, '<day> de <Month Text> de <year4>.'))
            {
            }
            column(w_firma;
            w_firma)
            {
            }
            column(w_representa;
            w_representa)
            {
            }
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group("DATOS DEL PAGADOR")
                {
                    Caption = 'DATOS DEL PAGADOR';

                    group(Control1100234002)
                    {
                        ShowCaption = false;

                        group(Control1100234003)
                        {
                            ShowCaption = false;

                            field(w_NIF; w_NIF)
                            {
                                ApplicationArea = All;
                                Caption = 'N.I.F.';
                            }
                        }
                        group(Control1100234005)
                        {
                            ShowCaption = false;

                            field(W_NOMBRE; W_NOMBRE)
                            {
                                ApplicationArea = All;
                                Caption = 'Apellidos y Nombre o Razón Social';
                            }
                        }
                    }
                    group(Control1100234007)
                    {
                        ShowCaption = false;

                        group(Control1100234009)
                        {
                            ShowCaption = false;

                            field(W_CALLE; W_CALLE)
                            {
                                ApplicationArea = All;
                                Caption = 'Tipo de vía';
                            }
                        }
                        group(Control1100234011)
                        {
                            ShowCaption = false;

                            field(W_DIRECCION; W_DIRECCION)
                            {
                                ApplicationArea = All;
                                Caption = 'Nombre de la vía pública';
                            }
                        }
                        group(Control1100234012)
                        {
                            ShowCaption = false;

                            field("W_Número"; W_Número)
                            {
                                ApplicationArea = All;
                                Caption = 'Número';
                            }
                        }
                        group(Control1100234014)
                        {
                            ShowCaption = false;

                            field(w_Municipio; w_Municipio)
                            {
                                ApplicationArea = All;
                                Caption = 'Municipio';
                            }
                        }
                        group(Control1100234016)
                        {
                            ShowCaption = false;

                            field(w_CP; w_CP)
                            {
                                ApplicationArea = All;
                                Caption = 'Código postal';
                            }
                        }
                    }
                }
                field(W_FECHA; W_FECHA)
                {
                    ApplicationArea = All;
                    Caption = 'Fecha presentación';
                }
                field(w_firma; w_firma)
                {
                    ApplicationArea = All;
                    Caption = 'Firmado por';
                }
                field(w_representa; w_representa)
                {
                    ApplicationArea = All;
                    Caption = 'En calidad de';
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
        Texto1 = 'CERTIFICADO de Retenciones e Ing. a Cuenta del Impuesto sobre la Renta de las personas Físicas (artículo 59.Tres del Reglamento del I.R.P.F.)';
        Texto2 = 'Datos correspondientes al ejercicio';
        Texto3 = 'Rendimiento de Actividades Profesionales y Premios';
        Texto4 = 'DATOS DEL PERCEPTOR:';
        Texto5 = 'N.I.F.';
        Texto6 = 'Apellidos y Nombre o Razón Social';
        Texto7 = 'Código Provincia';
        Texto8 = 'DATOS DEL PAGADOR:';
        Texto9 = 'Cl / Av / Pz';
        Texto10 = 'Nombre de la Vía Pública';
        Texto11 = 'Número';
        Texto12 = 'Municipio';
        Texto13 = 'Código postal';
        Texto14 = 'RENDIMIENTOS DE ACTIVIDADES PROFESIONALES:';
        Texto15 = 'Retribuciones Dinerarias...................';
        Texto16 = 'Retenciones';
        Texto17 = 'Importe Integro';
        Texto18 = '           Los  datos  expresados  figuran  en  el  Resumen   Anual   de  retenciones   e   Ingresos   a   cuenta del I. R. P. F.  (Mod.-191)  presentado  con  fecha';
        Texto19 = 'ante la Delegación/Administración de la A. E. A. T.  de  Madrid.';
        Texto20 = '           Y para que conste y sirva de justificante al interesado, en cumplimiento de lo dispuesto en el Artículo 59.3 del Reglamento del I.R.P.F., se expide la presente en Madrid, a';
        Texto21 = 'Fdo.';
        Texto22 = 'En calidad de';
    }
    trigger OnInitReport()
    begin
        "IBA.IRPF.OnBeforeExecuteReport"(Handled);
        if Handled then begin
            Error(HandledError);
        end;
        if w_recEmpresa.Get then begin
            w_NIF := w_recEmpresa."VAT Registration No.";
            W_NOMBRE := w_recEmpresa.Name;
            W_CALLE := 'CALLE';
            W_DIRECCION := w_recEmpresa.Address;
            w_Municipio := w_recEmpresa.City;
            w_CP := w_recEmpresa."Post Code";
        end
    end;

    trigger OnPreReport()
    begin
        if W_FECHA = 0D then Error('La fecha de presentación no puede ser vacía');
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_recEmpresa: Record "Company Information";
        w_NIF: Code[10];
        W_NOMBRE: Text[50];
        W_CALLE: Text[30];
        W_DIRECCION: Text[50];
        "W_Número": Integer;
        w_Municipio: Text[30];
        w_CP: Code[10];
        W_FECHA: Date;
        w_firma: Text[50];
        w_representa: Text[50];

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeExecuteReport"(var p_Handled: Boolean)
    begin
    end;
}
