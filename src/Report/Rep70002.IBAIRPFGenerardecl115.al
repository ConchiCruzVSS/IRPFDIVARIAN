report 70002 "IBA.IRPF.Generar decl 115"
{
    //ApplicationArea = All;
    Caption = 'Generación declaración mod. 115';
    //UsageCategory = Tasks;
    ProcessingOnly = true;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem("Mov. retención";
        "IBA.IRPF.Mov. retencion")
        {
            DataItemTableView = WHERE("No. inmueble proveedor" = FILTER(<> ''));
            RequestFilterFields = "Fecha registro", "Tipo de Perceptor";

            trigger OnAfterGetRecord()
            begin
                w_dlgVentana.Update(2, "No. proveedor");
                w_dlgVentana.Update(3, "Mov. retención"."No. mov.");
                if w_recProv.Get("No. proveedor") then;
                if Recurso.Get("No. proveedor") then;
                w_recEmpresa.Get;
                if "Mov. retención"."Tipo movimiento" = "Mov. retención"."Tipo movimiento"::Recurso then begin
                    if StrLen(Recurso."IBA.IRPF.CIF NIF") < 9 then
                        w_txtCIFNIF := PadStr('', 9 - StrLen(Recurso."IBA.IRPF.CIF NIF"), '0') + Recurso."IBA.IRPF.CIF NIF"
                    else
                        w_txtCIFNIF := Recurso."IBA.IRPF.CIF NIF";
                end
                else begin
                    if StrLen(w_recProv."VAT Registration No.") < 9 then
                        w_txtCIFNIF := PadStr('', 9 - StrLen(w_recProv."VAT Registration No."), '0') + w_recProv."VAT Registration No."
                    else
                        w_txtCIFNIF := w_recProv."VAT Registration No.";
                end;
                w_recDeclara.SetRange(Ejercicio, w_intEjercicio);
                w_recDeclara.SetRange("Cod. proveedor", "No. proveedor");
                w_recDeclara.SetRange("Clave percepcion", "Clave de Percepcion");
                w_recDeclara.SetRange("Tipo perceptor", "Tipo de Perceptor");
                w_recDeclara.SetRange(w_recDeclara."Epigrafes modelo 111", "Epigrafes modelo 111");
                w_recDeclara.SetRange(w_recDeclara."Modo de percepcion M111-180", "Modo de percepcion M111-180");
                w_recDeclara.SetRange(w_recDeclara."Tipo movimiento", "Tipo movimiento");
                w_recDeclara.SetRange(w_recDeclara."No. inmueble", "No. inmueble proveedor");
                if w_recDeclara.FindFirst then begin
                    if ("Importe retencion (DL)" > 0) then begin
                        if ("Mov. retención"."Base retencion (DL)" > 0) then
                            w_recDeclara."Percepcion integra" += (-1 * "Mov. retención"."Base retencion (DL)")
                        else
                            w_recDeclara."Percepcion integra" += "Mov. retención"."Base retencion (DL)";
                    end
                    else begin //RETENCIÓN ES NEGATIVA
                        if ("Mov. retención"."Base retencion (DL)" < 0) then
                            w_recDeclara."Percepcion integra" += (-1 * "Mov. retención"."Base retencion (DL)")
                        else
                            w_recDeclara."Percepcion integra" += "Mov. retención"."Base retencion (DL)";
                    end;
                    w_recDeclara."Retenciones practicadas" += (-1 * "Mov. retención"."Importe retencion (DL)");
                    w_recDeclara.Validate("Retenciones practicadas", w_recDeclara."Retenciones practicadas");
                    if w_recDeclara."Retenciones practicadas" < 0 then
                        w_recDeclara.Signo := 'N'
                    else
                        w_recDeclara.Signo := ' ';
                    w_recDeclara."Seguridad social" += "Mov. retención"."Seguridad social";
                    w_recDeclara."% Retencion" := "Mov. retención"."% Retencion";
                    w_recDeclara."Fecha devengo" := "Mov. retención"."Fecha registro";
                    w_recDeclara.Modify;
                end
                else begin
                    w_recDeclara.Init;
                    w_recDeclara."No. linea" += NoLinea;
                    NoLinea += 1;
                    w_recDeclara."Fecha presentacion" := w_dateFecha;
                    w_recDeclara.Ejercicio := w_intEjercicio;
                    w_recDeclara."NIF Perceptor" := "Mov. retención"."CIF/NIF";
                    w_recDeclara."Cod. proveedor" := "No. proveedor";
                    w_recDeclara."NIF Retenedor" := w_recEmpresa."VAT Registration No.";
                    if "Mov. retención"."Tipo movimiento" = "Mov. retención"."Tipo movimiento"::Recurso then begin
                        w_recDeclara."Apellidos y nombre" := CopyStr(w_recDeclara.QuitarAcentos(UpperCase(Recurso.Name)), 1, 40);
                        w_recDeclara.Provincia := Recurso.County;
                    end
                    else begin
                        w_recDeclara."Apellidos y nombre" := CopyStr(w_recDeclara.QuitarAcentos(UpperCase(w_recProv.Name)), 1, 40);
                        w_recDeclara.Provincia := w_recProv.County;
                    end;
                    RCodPostal.Reset;
                    if "Mov. retención"."Tipo movimiento" = "Mov. retención"."Tipo movimiento"::Recurso then
                        RCodPostal.SetRange(RCodPostal.Code, Recurso."Post Code")
                    else
                        RCodPostal.SetRange(RCodPostal.Code, w_recProv."Post Code");
                    if RCodPostal.FindFirst then w_recDeclara."Cod. provincia" := RCodPostal."County Code";
                    if (w_recDeclara."Cod. provincia" = '51') or (w_recDeclara."Cod. provincia" = '52') then
                        w_recDeclara."Ceuta o Melilla" := true
                    else
                        w_recDeclara."Ceuta o Melilla" := false;
                    w_recDeclara."Clave percepcion" := "Clave de Percepcion";
                    w_recDeclara."Tipo perceptor" := "Tipo de Perceptor";
                    w_recDeclara.Subclave := "Mov. retención"."Subclave percepcion";
                    w_recDeclara."Seguridad social" := "Mov. retención"."Seguridad social";
                    if ("Importe retencion (DL)" > 0) then begin
                        if ("Mov. retención"."Base retencion (DL)" > 0) then
                            w_recDeclara."Percepcion integra" := (-1 * "Mov. retención"."Base retencion (DL)")
                        else
                            w_recDeclara."Percepcion integra" := "Mov. retención"."Base retencion (DL)";
                    end
                    else begin //RETENCIÓN ES NEGATIVA
                        if ("Mov. retención"."Base retencion (DL)" < 0) then
                            w_recDeclara."Percepcion integra" := (-1 * "Mov. retención"."Base retencion (DL)")
                        else
                            w_recDeclara."Percepcion integra" := "Mov. retención"."Base retencion (DL)";
                    end;
                    w_recDeclara."Retenciones practicadas" := (-1 * "Mov. retención"."Importe retencion (DL)");
                    w_recDeclara.Validate("Retenciones practicadas", w_recDeclara."Retenciones practicadas");
                    if w_recDeclara."Retenciones practicadas" < 0 then
                        w_recDeclara.Signo := 'N'
                    else
                        w_recDeclara.Signo := ' ';
                    w_recDeclara."No residente" := "Mov. retención"."No residente";
                    if "Mov. retención"."Cod. recurso" <> '' then begin
                        w_recDeclara."% Retencion recursos" := "Mov. retención"."% Retencion";
                        w_recDeclara."Tipo movimiento" := w_recDeclara."Tipo movimiento"::Recurso;
                    end;
                    w_recDeclara."Fecha devengo" := "Mov. retención"."Fecha registro";
                    w_recDeclara."Epigrafes modelo 111" := "Mov. retención"."Epigrafes modelo 111";
                    w_recDeclara."Modo de percepcion M111-180" := "Mov. retención"."Modo de percepcion M111-180";
                    w_recDeclara."Tipo movimiento" := "Mov. retención"."Tipo movimiento";
                    w_recDeclara."No. inmueble" := "Mov. retención"."No. inmueble proveedor";
                    w_recDeclara.Insert;
                end
            end;

            trigger OnPreDataItem()
            begin
                FiltroFecha := "Mov. retención".GetFilter("Fecha registro");
                if FiltroFecha = '' then Error('Debe introducir filtro para Fecha registro');
                SetFilter("Fecha registro", FiltroFecha);
                if w_recDeclara.FindLast then
                    NoLinea += w_recDeclara."No. linea"
                else
                    NoLinea := 1;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group("Datos de la declaración")
                {
                    Caption = 'Datos de la declaración';

                    field(w_dateFecha; w_dateFecha)
                    {
                        ApplicationArea = All;
                        Caption = 'Fecha de presentación';
                    }
                    field(w_intEjercicio; w_intEjercicio)
                    {
                        ApplicationArea = All;
                        Caption = 'Ejercicio';
                    }
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
    }
    trigger OnInitReport()
    begin
        "IBA.IRPF.OnBeforeExecuteReport"(Handled);
        if Handled then begin
            Error(HandledError);
        end;
    end;

    trigger OnPreReport()
    begin
        if w_intEjercicio = 0 then Error('Introduzca el ejercicio de la declaración');
        if w_dateFecha = 0D then Error('Introduzca la fecha de presentación de la declaración');
        w_dlgVentana.Open('Generando la información para la declaración\' + 'Ejercicio        ###############1#\' + 'Proveedor        ###############2#\' + 'Mov. retencion   ###############3#\');
        w_dlgVentana.Update(1, w_intEjercicio);
        Clear(w_recDeclara2);
        w_recDeclara2.SetRange(w_recDeclara2.Ejercicio, w_intEjercicio);
        w_recDeclara2.SetRange(w_recDeclara2."Fecha presentacion", w_dateFecha);
        if w_recDeclara2.FindFirst then Error(TXTIBER0001);
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_intEjercicio: Integer;
        w_dateFecha: Date;
        w_dlgVentana: Dialog;
        w_recProv: Record Vendor;
        w_recEmpresa: Record "Company Information";
        w_txtCIFNIF: Text[20];
        w_recDeclara: Record "IBA.IRPF.Declaracion 115";
        w_recProvincia: Record "Area";
        w_cdPrefijCP: Code[2];
        w_intIndice: Integer;
        w_cdPrefijCPAux: Code[2];
        FiltroFecha: Text;
        NoLinea: Integer;
        RCodPostal: Record "Post Code";
        Recurso: Record Resource;
        w_recDeclara2: Record "IBA.IRPF.Declaracion 115";
        TXTIBER0001: Label 'Se han encontrado movimientos en la declaración con el mismo ejercicio y fecha de presentación. Debe eliminar manualmente estas líneas antes de continuar.';

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeExecuteReport"(var p_Handled: Boolean)
    begin
    end;
}
