report 70011 "IBA.IRPF.Generar fichero 193"
{
    //ApplicationArea = All;
    Caption = 'Generación fichero mod. 193';
    //UsageCategory = Tasks;
    ProcessingOnly = true;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem("Declaración 123-193 IRPF";
        "IBA.IRPF.Declaracion 123-193")
        {
            RequestFilterFields = "Tipo perceptor";
            RequestFilterHeading = 'Declaración 193 IRPF';

            trigger OnAfterGetRecord()
            var
                w_txtNifPerceptor: Text[9];
                w_txtNifRepre: Text[9];
                w_txtNombre: Text[40];
                w_txtClave: Text[1];
                w_txtSignoEspecie: Text[30];
                w_txtValoracion: Text[13];
            begin
                w_dlgVentana.Update(2, "Cod. proveedor");
                w_dlgVentana.Update(3, "NIF Perceptor");
                w_dlgVentana.Update(4, "Clave percepcion");
                if "Percepcion integra" <> 0 then begin
                    if StrLen("NIF Perceptor") > 9 then
                        w_txtNifPerceptor := CopyStr("NIF Perceptor", 1, 9)
                    else
                        w_txtNifPerceptor := "NIF Perceptor";
                    RellenarCeros(w_txtNifPerceptor, 9);
                    if "NIF Representante legal" <> '' then begin
                        if StrLen("NIF Perceptor") > 9 then
                            w_txtNifRepre := CopyStr("NIF Representante legal", 1, 9)
                        else
                            w_txtNifRepre := "NIF Perceptor";
                        RellenarCeros(w_txtNifPerceptor, 9);
                    end
                    else
                        RellenarBlancos(w_txtNifRepre, 9);
                    if StrLen("Apellidos y nombre") <= 40 then
                        w_txtNombre := Ascii2Ansi("Apellidos y nombre")
                    else
                        w_txtNombre := CopyStr(Ascii2Ansi("Apellidos y nombre"), 1, 40);
                    RellenarBlancos(w_txtNombre, 40);
                    if StrLen("Clave percepcion") > 1 then
                        w_txtClave := CopyStr("Clave percepcion", 1, 1)
                    else
                        w_txtClave := "Clave percepcion";
                    if Subclave = '' then
                        RellenarCeros(Subclave, 2)
                    else if StrLen(Subclave) = 1 then
                        RellenarCeros(Subclave, 2)
                    else
                        Subclave := CopyStr(Subclave, 1, 2);
                    if Signo = '' then RellenarBlancos(Signo, 1);
                    w_txtDecimal := Format("Percepcion integra", 3, '<Decimals>');
                    if StrPos(w_txtDecimal, ',') = 1 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                    else if StrPos(w_txtDecimal, ',') = 2 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                    else
                        w_txtDecimal := '00';
                    w_txtEntero := Format("Percepcion integra", 11, '<Integer>');
                    w_txtImpPercep2 := w_txtEntero + w_txtDecimal;
                    QuitarBlancos(w_txtImpPercep2);
                    RellenarCeros(w_txtImpPercep2, 13);
                    w_txtDecimal := Format("Retenciones practicadas", 3, '<Decimals>');
                    if StrPos(w_txtDecimal, ',') = 1 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                    else if StrPos(w_txtDecimal, ',') = 2 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                    else
                        w_txtDecimal := '00';
                    w_txtEntero := Format("Retenciones practicadas", 11, '<Integer>');
                    w_txtImpRet2 := w_txtEntero + w_txtDecimal;
                    QuitarBlancos(w_txtImpRet2);
                    RellenarCeros(w_txtImpRet2, 13);
                    RellenarCeros(w_txtEjercicioDevengo, 4);
                    Clear(w_txtBlanco);
                    RellenarCeros(w_txtBlanco, 12);
                    RellenarBlancos(w_txtMediador, 1);
                    RellenarCeros(w_txtClaveCodigo, 1);
                    RellenarBlancos(w_txtCodigoEmisor, 12);
                    w_txtNaturaleza := Subclave;
                    RellenarCeros(w_txtPago, 1);
                    RellenarBlancos(w_txtTipoCodigo, 1);
                    RellenarBlancos(w_txtCodigoCuentaValores, 20);
                    RellenarBlancos(w_txtPendiente, 1);
                    w_txtTipoPercepcion := '1';
                    RellenarCeros(w_txtImportePrestamista, 13);
                    RellenarCeros(w_txtBlanco2, 3);
                    RellenarCeros(w_txtImporteDeducciones, 13);
                    // % Retención.
                    w_txtEntero2 := Format("% Retencion", 2, '<Integer>');
                    w_txtDecimal := Format("% Retencion", 3, '<Decimals>');
                    if StrPos(w_txtDecimal, ',') = 1 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                    else if StrPos(w_txtDecimal, ',') = 2 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                    else
                        w_txtDecimal := '00';
                    w_txtPorcRetencion := w_txtEntero2 + w_txtDecimal;
                    QuitarBlancos(w_txtPorcRetencion);
                    RellenarCeros(w_txtPorcRetencion, 4);
                    RellenarCeros(w_txtIngresosAnteriores, 13);
                    RellenarBlancos(w_txtBlanco3, 13);
                    RellenarBlancos(w_txtNaturalezaDeclarante, 1);
                    RellenarCeros(w_FechaIniPrestamo, 8);
                    RellenarCeros(w_FechaVencimientoPrestamo, 8);
                    RellenarCeros(w_Compensaciones, 12);
                    RellenarCeros(w_Garantias, 12);
                    RellenarBlancos(w_txtBlanco4, 2);
                    w_CodProvincia := "Cod. provincia";
                    if w_CodProvincia = '' then RellenarCeros(w_CodProvincia, 2);
                    w_txtTextoSalida := '2' + '193' + w_txtEjercicio + w_txtCIFNIF + w_txtNifPerceptor + w_txtNifRepre + w_txtNombre + w_txtMediador + w_CodProvincia + w_txtClaveCodigo + w_txtCodigoEmisor + w_txtClave + w_txtNaturaleza + w_txtPago + w_txtTipoCodigo + w_txtCodigoCuentaValores + w_txtPendiente + w_txtEjercicioDevengo + w_txtTipoPercepcion + w_txtImportePrestamista + w_txtBlanco2 + w_txtImporteDeducciones + w_txtImpPercep2 + w_txtPorcRetencion + w_txtImpRet2 + w_txtIngresosAnteriores + w_txtBlanco3 + w_txtNaturalezaDeclarante + w_FechaIniPrestamo + w_FechaVencimientoPrestamo + w_Compensaciones + w_Garantias + w_txtBlanco4;
                    W_fileOutStream.WriteText(w_txtTextoSalida + CR + LF);
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange(Ejercicio, w_intEjercicio);
                SetFilter("Percepcion integra", '<>%1', 0);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Control1100234014)
                {
                    ShowCaption = false;

                    /*
                                field(w_txtArchExt; w_txtArchExt)
                                {
                                    ApplicationArea = All;
                                    Caption = 'Archivo Salida';

                                    trigger OnAssistEdit()
                                    var
                                        FileMgt: Codeunit "File Management";
                                    begin
                                        if w_txtArchExt = '' then
                                            w_txtArchExt := '.txt';

                                        // FILE - w_txtArchExt := FileManagement.SaveFileDialog(Text10709, w_txtArchExt, '');
                                    end;
                                }
                                */
                    field(w_intEjercicio; w_intEjercicio)
                    {
                        ApplicationArea = All;
                        Caption = 'Ejercicio';
                    }
                    field(w_optTipoSoporte; w_optTipoSoporte)
                    {
                        ApplicationArea = All;
                        Caption = 'Tipo de soporte';
                    }
                    field(w_txtNumJustificante; w_txtNumJustificante)
                    {
                        ApplicationArea = All;
                        Caption = 'Número justificante';
                    }
                    field(w_txtNumJustAnt; w_txtNumJustAnt)
                    {
                        ApplicationArea = All;
                        Caption = 'Número justificante anterior';
                    }
                    group("Tipo declaración")
                    {
                        Caption = 'Tipo declaración';

                        field(w_blnComplementaria; w_blnComplementaria)
                        {
                            ApplicationArea = All;
                            Caption = 'Complementaria';
                        }
                        field(w_blnSustitutiva; w_blnSustitutiva)
                        {
                            ApplicationArea = All;
                            Caption = 'Sustitutiva';
                        }
                    }
                    group("Datos del retenedor")
                    {
                        Caption = 'Datos del retenedor';

                        field(w_txtCIFNIF; w_txtCIFNIF)
                        {
                            ApplicationArea = All;
                            Caption = 'CIF / NIF';
                        }
                        field(w_txtRazonSocial; w_txtRazonSocial)
                        {
                            ApplicationArea = All;
                            Caption = 'Razón social';
                        }
                        group("Persona con quien relacionarse")
                        {
                            Caption = 'Persona con quien relacionarse';

                            field(w_txtTelPersona; w_txtTelPersona)
                            {
                                ApplicationArea = All;
                                Caption = 'Teléfono';
                            }
                            field(w_txtNombrePersona; w_txtNombrePersona)
                            {
                                ApplicationArea = All;
                                Caption = 'Apellidos y nombre';
                            }
                        }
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
        CR := 13;
        LF := 10;
        w_dlgVentana.Open('Generando el fichero de la declaracion\' + 'Nombre fichero: #################1#\' + 'Retenciones:\' + '     Proveedor   #################2#\' + '     NIF:        #################3#\' + '     Clave perc. #################4#\');
        w_dlgVentana.Update(1, w_txtArchExt);
        //if w_txtArchExt = '' then
        //    Error('Introduzca el path donde generar el fichero');
        if w_intEjercicio = 0 then Error('Introduzca el ejercicio del que quiere generar el fichero');
        if w_optTipoSoporte = w_optTipoSoporte::" " then Error('Seleccione el tipo de soporte');
        if w_txtCIFNIF = '' then Error('Introduzca el NIF del declarante');
        if w_txtRazonSocial = '' then Error('Introduzca la Razón Social del declarante');
        if w_blnSustitutiva then if w_txtNumJustAnt = '' then Error('Introduzca el número de justificante anterior');
        //EJB Clear(w_fileArchSalida);
        // FILE - w_fileArchSalida.TEXTMODE := true;
        // FILE - w_fileArchSalida.WRITEMODE := true;
        // FILE - w_fileArchSalida.CREATE(w_txtArchExt);
        //EJBw_fileArchSalida.Blob.CreateOutStream(W_fileOutStream);
        //IBA NPC Pasar a BC14 
        w_fileArchSalida.CreateOutStream(W_fileOutStream);
        w_txtEjercicio := Format(w_intEjercicio);
        if StrLen(w_txtEjercicio) <> 4 then Error('Debe introducir los 4 dígitos en el ejercicio');
        RellenarCeros(w_txtCIFNIF, 9);
        RellenarBlancos(w_txtRazonSocial, 40);
        if w_optTipoSoporte = w_optTipoSoporte::"CD-R" then
            w_txtSoporte := 'C'
        else
            w_txtSoporte := 'T';
        if w_intTelefono <> 0 then begin
            w_txtTelPersona := Format(w_intTelefono);
            if StrLen(w_txtTelPersona) <> 9 then Error('El número de teléfono introducido no es válido');
        end
        else
            RellenarCeros(w_txtTelPersona, 9);
        RellenarBlancos(w_txtNombrePersona, 40);
        w_TtxtNumJustificante := Format(w_txtNumJustificante);
        if StrLen(w_TtxtNumJustificante) <> 10 then RellenarCeros(w_TtxtNumJustificante, 10);
        w_TtxtNumJustificante := '173' + w_TtxtNumJustificante;
        if w_blnComplementaria then
            w_txtDeclara := 'C'
        else
            w_txtDeclara := ' ';
        if w_blnSustitutiva then
            w_txtDeclara := w_txtDeclara + 'S'
        else
            w_txtDeclara := w_txtDeclara + ' ';
        if w_blnSustitutiva then begin
            w_TtxtNumJustAnt := Format(w_txtNumJustAnt);
            if StrLen(w_TtxtNumJustAnt) <> 13 then Error('El número de justificante debe tener longitud 13');
        end
        else
            RellenarCeros(w_TtxtNumJustAnt, 13);
        //Calculamos el número total de perceptores.
        w_recDecla.Reset;
        w_recDecla.CopyFilters("Declaración 123-193 IRPF");
        w_recDecla.SetRange(Ejercicio, w_intEjercicio);
        w_recDecla.SetFilter("Percepcion integra", '<>%1', 0);
        w_intNumPercep := w_recDecla.Count;
        w_txtNumPercep := Format(w_intNumPercep);
        RellenarCeros(w_txtNumPercep, 9);
        //Importe total de percepciones;
        if w_recDecla.Find('-') then
            if "Declaración 123-193 IRPF".GetFilters = '' then begin
                w_recDecla.CalcFields("Importe percepcion dec", "Importe retencion dec");
                w_DecImpPercepcion := w_recDecla."Importe percepcion dec";
                w_DecImpReten := w_recDecla."Importe retencion dec";
            end
            else begin
                w_DecImpPercepcion := 0;
                w_DecImpReten := 0;
                repeat
                    w_DecImpPercepcion += w_recDecla."Percepcion integra";
                    w_DecImpReten += w_recDecla."Retenciones practicadas";
                until w_recDecla.Next = 0;
            end;
        w_txtDecimal := Format(w_DecImpPercepcion, 3, '<Decimals>');
        if StrPos(w_txtDecimal, ',') = 1 then
            w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
        else if StrPos(w_txtDecimal, ',') = 2 then
            w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
        else
            w_txtDecimal := '00';
        w_txtEntero := Format(w_DecImpPercepcion, 13, '<Integer>');
        w_txtImpPercep := w_txtEntero + w_txtDecimal;
        QuitarBlancos(w_txtImpPercep);
        RellenarCeros(w_txtImpPercep, 15);
        //Importe total retenciones
        w_txtDecimal := Format(w_DecImpReten, 3, '<Decimals>');
        if StrPos(w_txtDecimal, ',') = 1 then
            w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
        else if StrPos(w_txtDecimal, ',') = 2 then
            w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
        else
            w_txtDecimal := '00';
        w_txtEntero := Format(w_DecImpReten, 13, '<Integer>');
        w_txtImpRet := w_txtEntero + w_txtDecimal;
        QuitarBlancos(w_txtImpRet);
        RellenarCeros(w_txtImpRet, 15);
        //Nuevo.
        RellenarCeros(w_txtImpRetIngresado, 15);
        RellenarCeros(w_txtIngEjerciciosAnt, 15);
        //Periodificación.
        RellenarCeros(w_txtRetIngresosACuenta, 15);
        RellenarCeros(w_txtImpRetEIngresosIngresado, 15);
        RellenarCeros(w_txtGastos, 15);
        w_txtNaturalezaDeclarante := ' ';
        RellenarBlancos(w_txtBlanco, 15);
        w_txtTextoSalida := '1' + '193' + w_txtEjercicio + w_txtCIFNIF + w_txtRazonSocial + w_txtSoporte + w_txtTelPersona + w_txtNombrePersona + w_TtxtNumJustificante + w_txtDeclara + w_TtxtNumJustAnt + w_txtNumPercep + w_txtImpPercep + w_txtImpRet + w_txtImpRetIngresado + w_txtIngEjerciciosAnt + w_txtRetIngresosACuenta + w_txtGastos + w_txtNaturalezaDeclarante + w_txtBlanco;
        W_fileOutStream.WriteText(w_txtTextoSalida + CR + LF);
    end;

    trigger OnPostReport()
    begin
        w_dlgVentana.CLOSE;
        //EJBw_fileArchSalida.blob.CreateInStream(W_fileInStream);
        //IBA NPC Pasar a BC14 
        w_fileArchSalida.CreateInStream(W_fileInStream);
        GtextTofile := 'D193.ASC';
        DownloadFromStream(W_fileInStream, GtextDialogtitle, GtextTolder, GtextToFilter, GtextTofile)
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_txtArchExt: Text;
        w_intEjercicio: Integer;
        w_txtRazonSocial: Text[40];
        w_optTipoSoporte: Option " ","CD-R","Telemática";
        w_txtNumJustificante: Text[10];
        w_txtNumJustAnt: Text[13];
        w_blnComplementaria: Boolean;
        w_blnSustitutiva: Boolean;
        w_txtCIFNIF: Text[9];
        w_txtTelPersona: Text[9];
        w_txtNombrePersona: Text[40];
        w_dlgVentana: Dialog;
        //EJBw_fileArchSalida: Record TempBlob; //IBA NPC Pasar a BC14
        //IBA NPC Pasar a BC14 
        w_fileArchSalida: Codeunit "Temp Blob";
        W_fileOutStream: OutStream;
        W_fileInStream: InStream;
        w_txtEjercicio: Text[4];
        w_txtSoporte: Text[1];
        w_intTelefono: Integer;
        w_TtxtNumJustificante: Text[13];
        w_txtDeclara: Text[2];
        w_TtxtNumJustAnt: Text[13];
        w_recDecla: Record "IBA.IRPF.Declaracion 123-193";
        w_intNumPercep: Integer;
        w_txtNumPercep: Text[9];
        w_DecImpPercepcion: Decimal;
        w_DecImpReten: Decimal;
        w_txtSigno: Text[1];
        w_txtDecimal: Text[3];
        w_txtEntero: Text[13];
        w_txtImpPercep: Text[15];
        w_txtImpRet: Text[15];
        w_txtBlanco: Text[15];
        w_txtTextoSalida: Text[250];
        w_txtEspecie: Text[40];
        w_txtEjercicioDevengo: Text[4];
        w_txtCeuta: Text[1];
        w_txtDatosAdicionales: Text[98];
        RProveedor: Record Vendor;
        CodPostal: Code[20];
        Prolong: Text[1];
        "AñoNac": Text[4];
        SituacionF: Text[1];
        Disca: Text[1];
        Rela: Text[1];
        Movili: Text[1];
        Reduc: Text[13];
        GastosDeducibles: Text[13];
        Pension: Text[13];
        Anualidad: Text[13];
        Menor3: Text[1];
        Menor3PorEntero: Text[1];
        Resto: Text[2];
        RestoPorEntero: Text[2];
        "Disca>33<65": Text[2];
        "Disca>33<65Ent": Text[2];
        DiscaMovRed: Text[2];
        DiscaMovRedEnt: Text[2];
        "Disca>65": Text[2];
        "Disca>65Ent": Text[2];
        "Asce>33<65": Text[2];
        "Asce>33<65Ent": Text[2];
        AsceMovRed: Text[2];
        AsceMovRedEnt: Text[2];
        "Asce>65": Text[2];
        "Asce>65Ent": Text[2];
        AsceMen75: Text[1];
        AsceMen75Ent: Text[1];
        AsceMayorIgual75: Text[1];
        AsceMayorIgual75Ent: Text[1];
        Decimales: Text[2];
        NifCony: Text[9];
        AsciiStr: Text[250];
        AnsiStr: Text[250];
        CharVar: array[32] of Char;
        w_txtImpRetIngresado: Text[15];
        w_txtIngEjerciciosAnt: Text[15];
        w_DecIngEjerciciosAnt: Decimal;
        w_txtImpRetEIngresosIngresado: Text[15];
        W_DecImpRetEIngresosIngresado: Decimal;
        w_txtGastos: Text[15];
        w_txtNaturalezaDeclarante: Text[1];
        w_txtMediador: Text[1];
        w_txtClaveCodigo: Text[1];
        w_txtCodigoEmisor: Text[12];
        w_txtNaturaleza: Text[2];
        w_txtPago: Text[1];
        w_txtTipoCodigo: Text[1];
        w_txtCodigoCuentaValores: Text[20];
        w_txtPendiente: Text[1];
        w_txtTipoPercepcion: Text[1];
        w_txtImportePrestamista: Text[13];
        w_txtBlanco2: Text[3];
        w_txtImporteDeducciones: Text[13];
        w_txtImpPercep2: Text[13];
        w_txtImpRet2: Text[13];
        w_txtEntero2: Text[2];
        w_txtPorcRetencion: Text[4];
        w_txtIngresosAnteriores: Text[13];
        w_txtRetIngresosACuenta: Text[15];
        w_txtBlanco3: Text[13];
        w_FechaIniPrestamo: Text[8];
        w_FechaVencimientoPrestamo: Text[8];
        w_Compensaciones: Text[12];
        w_Garantias: Text[12];
        w_txtBlanco4: Text[2];
        w_CodProvincia: Text[2];
        FileManagement: Codeunit "File Management";
        Text10709: Label 'Path to export 340 file.';
        GtextDialogtitle: Label 'Declaración 193';
        GtextTolder: Label '';
        GtextToFilter: Label '';
        GtextTofile: Text;
        CR: char;
        LF: Char;

    procedure RellenarCeros(var text: Text;
    long: Integer)
    begin
        while StrLen(text) < long do begin
            text := '0' + text;
        end;
    end;

    procedure RellenarBlancos(var text: Text;
    long: Integer)
    begin
        while StrLen(text) < long do begin
            text := text + ' ';
        end;
    end;

    procedure QuitarBlancos(var texto: Text)
    begin
        while (texto <> '') and (texto[1] = ' ') do texto := CopyStr(texto, 2, StrLen(texto));
    end;

    procedure Ansi2Ascii(_Text: Text[250]): Text[250]
    begin
        MakeVars;
        exit(ConvertStr(_Text, AnsiStr, AsciiStr));
    end;

    procedure Ascii2Ansi(_Text: Text[250]): Text[250]
    begin
        MakeVars;
        exit(ConvertStr(_Text, AsciiStr, AnsiStr));
    end;

    procedure MakeVars()
    begin
        AsciiStr := 'ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜ¢£¥ƒáíóúñÑªº¿¬½¼¡«»¦¦¦¦¦…†‡ˆ¦¦++Ž++--+-+–—++--¦-+';
        AsciiStr := AsciiStr + 'Ÿ¨©­®¯i´¸¹++¦_¦ÃØÊßËÌÍÎµÏÐÒÓÔÕ×ØÙÚ±=ÝÞã÷ð°õ·øý²¦ ';
        CharVar[1] := 196;
        CharVar[2] := 197;
        CharVar[3] := 201;
        CharVar[4] := 242;
        CharVar[5] := 220;
        CharVar[6] := 186;
        CharVar[7] := 191;
        CharVar[8] := 188;
        CharVar[9] := 187;
        CharVar[10] := 193;
        CharVar[11] := 194;
        CharVar[12] := 192;
        CharVar[13] := 195;
        CharVar[14] := 202;
        CharVar[15] := 203;
        CharVar[16] := 200;
        CharVar[17] := 205;
        CharVar[18] := 206;
        CharVar[19] := 204;
        CharVar[20] := 175;
        CharVar[21] := 223;
        CharVar[22] := 213;
        CharVar[23] := 254;
        CharVar[24] := 218;
        CharVar[25] := 219;
        CharVar[26] := 217;
        CharVar[27] := 180;
        CharVar[28] := 177;
        CharVar[29] := 176;
        CharVar[30] := 185;
        CharVar[31] := 179;
        CharVar[32] := 178;
        AnsiStr := '—ýÒËÍÊÎÏÓÔÐÙØÕ' + Format(CharVar[1]) + Format(CharVar[2]) + Format(CharVar[3]) + 'µ–Þ÷' + Format(CharVar[4]);
        AnsiStr := AnsiStr + 'øõ ´' + Format(CharVar[5]) + '°ú¹¸âß×Ý·±©¬' + Format(CharVar[6]) + Format(CharVar[7]);
        AnsiStr := AnsiStr + '«¼' + Format(CharVar[8]) + 'í½' + Format(CharVar[9]) + '___ªª' + Format(CharVar[10]) + Format(CharVar[11]);
        AnsiStr := AnsiStr + Format(CharVar[12]) + 'ªª++óÑ++--+-+Ì' + Format(CharVar[13]) + '++--ª-+ñÚ¨';
        AnsiStr := AnsiStr + Format(CharVar[14]) + Format(CharVar[15]) + Format(CharVar[16]) + 'i' + Format(CharVar[17]) + Format(CharVar[18]);
        AnsiStr := AnsiStr + 'Ÿ++__ª' + Format(CharVar[19]) + Format(CharVar[20]) + '®' + Format(CharVar[21]) + '¯­ã';
        AnsiStr := AnsiStr + Format(CharVar[22]) + '…' + Format(CharVar[23]) + 'Ã' + Format(CharVar[24]) + Format(CharVar[25]);
        AnsiStr := AnsiStr + Format(CharVar[26]) + '²¦»' + Format(CharVar[27]) + '¡' + Format(CharVar[28]) + '=Ž†ºðˆ' + Format(CharVar[29]);
        AnsiStr := AnsiStr + '¿‡' + Format(CharVar[30]) + Format(CharVar[31]) + Format(CharVar[32]) + '_ ';
    end;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeExecuteReport"(var p_Handled: Boolean)
    begin
    end;
}
