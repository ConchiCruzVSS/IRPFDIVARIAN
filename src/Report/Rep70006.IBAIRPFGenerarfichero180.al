report 70006 "IBA.IRPF.Generar fichero 180"
{
    //ApplicationArea = All;
    Caption = 'Generación fichero mod. 180';
    //UsageCategory = Tasks;
    ProcessingOnly = true;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem("Declaración 115-180 IRPF";
        "IBA.IRPF.Declaracion 115")
        {
            RequestFilterFields = "Tipo perceptor";
            RequestFilterHeading = 'Declaración 180 IRPF';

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
                    if "NIF Representante legal" <> '' then
                        w_txtNifRepre := CopyStr("NIF Representante legal", 1, 9)
                    else
                        RellenarBlancos(w_txtNifRepre, 9);
                    if StrLen("Apellidos y nombre") <= 40 then
                        w_txtNombre := "Apellidos y nombre"
                    else
                        w_txtNombre := CopyStr("Apellidos y nombre", 1, 40);
                    RellenarBlancos(w_txtNombre, 40);
                    if Signo = '' then RellenarBlancos(Signo, 1);
                    w_txtDecimal := Format("Percepcion integra", 3, '<Decimals>');
                    if StrPos(w_txtDecimal, ',') = 1 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                    else if StrPos(w_txtDecimal, ',') = 2 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                    else
                        w_txtDecimal := '00';
                    w_txtEntero2 := Format("Percepcion integra", 11, '<Integer>');
                    w_txtImpPercep2 := w_txtEntero2 + w_txtDecimal;
                    QuitarBlancos(w_txtImpPercep2);
                    RellenarCeros(w_txtImpPercep2, 13);
                    w_txtDecimal := Format("Retenciones practicadas", 3, '<Decimals>');
                    if StrPos(w_txtDecimal, ',') = 1 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                    else if StrPos(w_txtDecimal, ',') = 2 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                    else
                        w_txtDecimal := '00';
                    w_txtEntero2 := Format("Retenciones practicadas", 11, '<Integer>');
                    w_txtImpRet2 := w_txtEntero2 + w_txtDecimal;
                    QuitarBlancos(w_txtImpRet2);
                    RellenarCeros(w_txtImpRet2, 13);
                    // % Retención.
                    w_txtEntero := CopyStr(Format("% Retencion"), 1, 13);
                    if StrPos(w_txtEntero, ',') <> 0 then w_txtEntero := SelectStr(1, w_txtEntero);
                    w_txtDecimal := Format("% Retencion", 3, '<Decimals>');
                    if StrPos(w_txtDecimal, ',') = 1 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                    else if StrPos(w_txtDecimal, ',') = 2 then
                        w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                    else
                        w_txtDecimal := '00';
                    TxtPorcRetencion := w_txtEntero + w_txtDecimal;
                    QuitarBlancos(TxtPorcRetencion);
                    RellenarCeros(TxtPorcRetencion, 4);
                    //PERCEPCIONES EN ESPECIE
                    RellenarBlancos(w_txtSignoEspecie, 1);
                    RellenarCeros(w_txtValoracion, 13);
                    w_txtEspecie := w_txtSignoEspecie + w_txtValoracion + w_txtValoracion + w_txtValoracion;
                    RellenarCeros(w_txtEjercicioDevengo, 4);
                    // Modalidad.
                    if "Declaración 115-180 IRPF"."Modo de percepcion M111-180" = "Declaración 115-180 IRPF"."Modo de percepcion M111-180"::Dinerarias then
                        Modalidad := '1'
                    else if "Declaración 115-180 IRPF"."Modo de percepcion M111-180" = "Declaración 115-180 IRPF"."Modo de percepcion M111-180"::Especie then Modalidad := '2';
                    Clear(w_txtBlanco);
                    RellenarBlancos(w_txtBlanco, 173);
                    CodProvincia := CopyStr("Cod. provincia", 1, 2);
                    RellenarBlancos(CodProvincia, 2);
                    if Inmuebles.Get("Declaración 115-180 IRPF"."No. inmueble", "Declaración 115-180 IRPF"."Cod. proveedor") then begin
                        case Inmuebles."Situacion inmueble" of
                            0:
                                begin
                                    TxtSituacion := '1';
                                end;
                            1:
                                begin
                                    TxtSituacion := '2';
                                end;
                            2:
                                begin
                                    TxtSituacion := '3';
                                end;
                        end;
                        RellenarBlancos(TxtSituacion, 1);
                        TxtRefCatastral := Inmuebles."Referencia catastral";
                        RellenarBlancos(TxtRefCatastral, 20);
                        TxtTipoDeVia := Inmuebles."Tipo de via";
                        RellenarBlancos(TxtTipoDeVia, 5);
                        TxtNombreVia := Inmuebles."Nombre via publica";
                        RellenarBlancos(TxtNombreVia, 50);
                        TxtTipoNumeracion := Inmuebles."Tipo de numeracion";
                        RellenarBlancos(TxtTipoNumeracion, 3);
                        TxtNumCasa := Inmuebles."Numero de casa";
                        RellenarCeros(TxtNumCasa, 5);
                        TxtCalificadorNum := Inmuebles."Calificador del numero";
                        RellenarBlancos(TxtCalificadorNum, 3);
                        TxtBloque := Inmuebles.Bloque;
                        RellenarBlancos(TxtBloque, 3);
                        TxtPortal := Inmuebles.Portal;
                        RellenarBlancos(TxtPortal, 3);
                        TxtEscalera := Inmuebles.Escalera;
                        RellenarBlancos(TxtEscalera, 3);
                        TxtPlantaPiso := Inmuebles."Planta o piso";
                        RellenarBlancos(TxtPlantaPiso, 3);
                        TxtPuerta := Inmuebles.Puerta;
                        RellenarBlancos(TxtPuerta, 3);
                        TxtComplemento := Inmuebles.Complemento;
                        RellenarBlancos(TxtComplemento, 40);
                        TxtLocalidadPoblacion := Inmuebles."Localidad o poblacion";
                        RellenarBlancos(TxtLocalidadPoblacion, 30);
                        TxtMunicipio := Inmuebles.Municipio;
                        RellenarBlancos(TxtMunicipio, 30);
                        TxtCodMunicipio := Inmuebles."Cod. Municipio";
                        RellenarBlancos(TxtCodMunicipio, 5);
                        TxtCodProvincia := Inmuebles."Cod. Provincia";
                        RellenarBlancos(TxtCodProvincia, 2);
                        TxtCodPostal := CopyStr(Inmuebles."Cod. Postal", 1, 5);
                        RellenarBlancos(TxtCodPostal, 5);
                    end;
                    w_txtTextoSalida := '2' + '180' + w_txtEjercicio + w_txtCIFNIF + w_txtNifPerceptor + w_txtNifRepre + w_txtNombre + CodProvincia + Modalidad + Signo + w_txtImpPercep2 + TxtPorcRetencion + w_txtImpRet2 + w_txtEjercicioDevengo + TxtSituacion + TxtRefCatastral + TxtTipoDeVia + TxtNombreVia + TxtTipoNumeracion + TxtNumCasa + TxtCalificadorNum + TxtBloque + TxtPortal + TxtEscalera + TxtPlantaPiso;
                    w_txtTextoSalida1 := TxtPuerta + TxtComplemento + TxtLocalidadPoblacion + TxtMunicipio + TxtCodMunicipio + TxtCodProvincia + TxtCodPostal;
                    w_txtTextoSalida2 := w_txtBlanco;
                    W_fileOutStream.WriteText(w_txtTextoSalida + w_txtTextoSalida1 + w_txtTextoSalida2 + CR + LF);
                end;
            end;

            trigger OnPostDataItem()
            begin
                // FILE - w_fileArchSalida.CLOSE;
                // FILE - FileManagement.DownloadToFile(ServerTempFileName, w_txtArchExt);
                //EJBw_fileArchSalida.blob.CreateInStream(W_fileInStream); //IBA NPC Pasar a BC14
                //IBA NPC Pasar a BC14 
                w_fileArchSalida.CreateInStream(W_fileInStream);
                GtextTofile := 'D180.ASC';
                DownloadFromStream(W_fileInStream, GtextDialogtitle, GtextTolder, GtextToFilter, GtextTofile)
            end;

            trigger OnPreDataItem()
            begin
                if "Declaración 115-180 IRPF".GetFilter("Tipo perceptor") = '' then Error('Debe indicar tipo de perceptor para generar el fichero');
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
    var
        RBMgt: Codeunit "File Management";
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
        // FILE - ServerTempFileName := RBMgt.ServerTempFileName('txt');
        //EJBClear(w_fileArchSalida);
        // FILE - w_fileArchSalida.TEXTMODE := true;
        // FILE - w_fileArchSalida.WRITEMODE := true;
        // FILE - w_fileArchSalida.CREATE(ServerTempFileName);
        //EJBw_fileArchSalida.Blob.CreateOutStream(W_fileOutStream); //IBA NPC Pasar a BC14
        //IBA NPC Pasar a BC14 
        w_fileArchSalida.CreateOutStream(W_fileOutStream);
        w_txtEjercicio := Format(w_intEjercicio);
        if StrLen(w_txtEjercicio) <> 4 then Error('Debe introducir los 4 dígitos en el ejercicio');
        RellenarCeros(w_txtCIFNIF, 9);
        RellenarBlancos(w_txtRazonSocial, 40);
        if w_optTipoSoporte = w_optTipoSoporte::Cinta then
            w_txtSoporte := 'C'
        else if w_optTipoSoporte = w_optTipoSoporte::Disquete then
            w_txtSoporte := 'D'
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
        w_TtxtNumJustificante := '180' + w_TtxtNumJustificante;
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
        w_recDecla.CopyFilters("Declaración 115-180 IRPF");
        w_recDecla.SetRange(Ejercicio, w_intEjercicio);
        w_recDecla.SetFilter("Percepcion integra", '<>%1', 0);
        w_intNumPercep := w_recDecla.Count;
        w_txtNumPercep := Format(w_intNumPercep);
        RellenarCeros(w_txtNumPercep, 9);
        //Importe total de percepciones;
        if w_recDecla.Find('-') then
            if "Declaración 115-180 IRPF".GetFilters = '' then begin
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
        if w_DecImpPercepcion < 0 then
            w_txtSigno := 'N'
        else
            w_txtSigno := ' ';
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
        RellenarBlancos(w_txtBlanco, 62);
        RellenarBlancos(TxtSello, 13);
        RellenarBlancos(TxtSello2, 250);
        //Creamos la primera línea correspondiente al Registro del retenedor
        w_txtTextoSalida := '1' + '180' + w_txtEjercicio + w_txtCIFNIF + w_txtRazonSocial + w_txtSoporte + w_txtTelPersona + w_txtNombrePersona + w_TtxtNumJustificante + w_txtDeclara + w_TtxtNumJustAnt + w_txtNumPercep + w_txtSigno + w_txtImpPercep + w_txtImpRet + w_txtBlanco;
        W_fileOutStream.WriteText(w_txtTextoSalida + TxtSello + TxtSello2 + CR + LF);
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_txtArchExt: Text;
        w_intEjercicio: Integer;
        w_txtRazonSocial: Text[40];
        w_optTipoSoporte: Option " ",Cinta,Disquete,"Telemática";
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
        w_recDecla: Record "IBA.IRPF.Declaracion 115";
        w_intNumPercep: Integer;
        w_txtNumPercep: Text[9];
        w_DecImpPercepcion: Decimal;
        w_DecImpReten: Decimal;
        w_txtSigno: Text[12];
        w_txtDecimal: Text[3];
        w_txtEntero: Text[13];
        w_txtEntero2: Text[11];
        w_txtImpPercep: Text[15];
        w_txtImpPercep2: Text[13];
        w_txtImpRet: Text[15];
        w_txtImpRet2: Text[13];
        w_txtBlanco: Text[173];
        w_txtTextoSalida: Text[250];
        w_txtEspecie: Text[40];
        w_txtEjercicioDevengo: Text[4];
        w_txtCeuta: Text[1];
        w_txtDatosAdicionales: Text[98];
        RProveedor: Record Vendor;
        CodPostal: Code[20];
        Modalidad: Text[1];
        TxtPorcRetencion: Text[4];
        TxtSello: Text[13];
        ServerTempFileName: Text[1024];
        FileManagement: Codeunit "File Management";
        Text10709: Label 'Path to export 340 file.';
        "// var INC-2015-10-46478": Integer;
        TxtSello2: Text[250];
        Inmuebles: Record "IBA.IRPF.Inmuebles proveedores";
        TxtSituacion: Text[1];
        TxtRefCatastral: Text[20];
        TxtTipoDeVia: Text[5];
        TxtNombreVia: Text[50];
        TxtTipoNumeracion: Text[3];
        TxtNumCasa: Text[5];
        TxtCalificadorNum: Text[3];
        TxtBloque: Text[3];
        TxtPortal: Text[3];
        TxtEscalera: Text[3];
        TxtPlantaPiso: Text[3];
        TxtPuerta: Text[3];
        TxtComplemento: Text[40];
        TxtLocalidadPoblacion: Text[30];
        TxtMunicipio: Text[30];
        TxtCodMunicipio: Text[5];
        TxtCodProvincia: Text[2];
        TxtCodPostal: Text[5];
        w_txtTextoSalida1: Text[250];
        w_txtTextoSalida2: Text[250];
        ConvierteCaracteres: Codeunit "IBA.IRPF.ANSI to ASCII convert";
        AsciiStr: Text[250];
        AnsiStr: Text[250];
        CharVar: array[32] of Char;
        CodProvincia: Text[2];
        GtextDialogtitle: Label 'Declaración 180';
        GtextTolder: Label '';
        GtextToFilter: Label '';
        GtextTofile: Text;
        CR: Char;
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
