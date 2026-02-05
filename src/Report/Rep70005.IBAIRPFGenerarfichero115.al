report 70005 "IBA.IRPF.Generar fichero 115"
{
    //ApplicationArea = All;
    Caption = 'Generación fichero mod. 115';
    //UsageCategory = Tasks;
    ProcessingOnly = true;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem("Purchase Header";
        "Purchase Header")
        {
            RequestFilterFields = "Posting Date", "IBA.IRPF.Tipo perceptor";

            trigger OnPreDataItem()
            begin
                if "Purchase Header".GetFilter("Purchase Header"."IBA.IRPF.Tipo perceptor") = '' then Error('Debe indicar tipo de perceptor para generar el fichero');
                CurrReport.Break;
            end;
        }
        dataitem("Integer";
        "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));

            trigger OnAfterGetRecord()
            begin
                Clear(MovRetencion);
                MovRetencion.SetCurrentKey("CIF/NIF", "Modo de percepcion M111-180", "Epigrafes modelo 111");
                //MovRetencion.SETRANGE(MovRetencion."CIF/NIF",DeclaracionIRPF."NIF Perceptor");
                MovRetencion.SetRange(MovRetencion."Fecha registro", FechaInicio, FechaFin);
                if TiposPerceptor <> '' then MovRetencion.SetRange(MovRetencion."Tipo de Perceptor", TiposPerceptor);
                FiltroTipoPerceptor := "Purchase Header".GetFilter("Purchase Header"."IBA.IRPF.Tipo perceptor");
                if FiltroTipoPerceptor <> '' then MovRetencion.SetFilter(MovRetencion."Tipo de Perceptor", FiltroTipoPerceptor);
                if MovRetencion.FindSet then begin
                    w_dlgVentana.Update(2, MovRetencion."No. proveedor");
                    w_dlgVentana.Update(3, MovRetencion."CIF/NIF");
                    C20Cif := MovRetencion."CIF/NIF";
                    C23Cif := MovRetencion."CIF/NIF";
                    repeat
                        if C11Cif <> MovRetencion."CIF/NIF" then begin
                            C11 += 1;
                            C11Cif := MovRetencion."CIF/NIF";
                        end
                        else begin
                            if C11 = 0 then C11 := 1;
                        end;
                        if (MovRetencion."Importe retencion (DL)" > 0) then begin
                            if (MovRetencion."Base retencion (DL)" > 0) then
                                C12 += (-1 * MovRetencion."Base retencion (DL)")
                            else
                                C12 += MovRetencion."Base retencion (DL)";
                        end
                        else begin //RETENCIÓN ES NEGATIVA
                            if (MovRetencion."Base retencion (DL)" < 0) then
                                C12 += (-1 * MovRetencion."Base retencion (DL)")
                            else
                                C12 += MovRetencion."Base retencion (DL)";
                        end;
                        C13 += (-1 * MovRetencion."Importe retencion (DL)");
                    until MovRetencion.Next = 0;
                end;
                C11txt := Format(C11);
                RellenarCeros(C11txt, 15);
                C12txt := Format(C12);
                RellenarCeros(C12txt, 17);
                RellenarCerosDecimales(C12txt, C12);
                C13txt := Format(C13);
                RellenarCeros(C13txt, 17);
                RellenarCerosDecimales(C13txt, C13);
                C39txt := Format(C39);
                RellenarCeros(C39txt, 17);
                RellenarCerosDecimales(C39txt, C39);
                C40 := C13 - C39;
                C40txt := Format(C40);
                RellenarCeros(C40txt, 17);
                RellenarCerosDecimales(C40txt, C40);
                if w_blnComplementaria then begin
                    Complementaria := 'X';
                    ComplementariaC := 'C';
                end
                else begin
                    Complementaria := ' ';
                    ComplementariaC := ' ';
                end;
                RellenarBlancos(C39NumJust, 13);
                RellenarBlancos(DomiciliacionIBAN, 34);
                RellenarBlancos(C9txt, 20);
                RellenarBlancos(ReservadoAEAT, 249);
                C56txt := '</T11501000>';
                W_fileOutStream.WriteText(w_txtTextoSalida + w_txtTextoSalida2 + '<T11501000>' + ComplementariaC + 'I' + w_txtCIFNIF + w_txtRazonSocial + C9txt + w_txtEjercicio + DetalleEjercicioTxt + C11txt + C12txt + C13txt + C39txt + C40txt + Complementaria + C39NumJust + DomiciliacionIBAN + ReservadoAEAT + C56txt + '</T1150' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + CR + LF);
            end;

            trigger OnPreDataItem()
            begin
                if Result0 then CurrReport.Break;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Control1100234001)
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
                    field(PeriodoEjercicio; PeriodoEjercicio)
                    {
                        ApplicationArea = All;
                        Caption = 'Periodo Ejercicio';

                        trigger OnValidate()
                        begin
                            // - 46478
                            DetalleEjercicio := 0;
                            // + 46478
                        end;
                    }
                    field(DetalleEjercicio; DetalleEjercicio)
                    {
                        ApplicationArea = All;
                        Caption = 'Detalle periodo Ejercicio';

                        trigger OnValidate()
                        begin
                            // - 46478
                            if PeriodoEjercicio = 2 then begin
                                if (DetalleEjercicio <> 13) and (DetalleEjercicio <> 14) and (DetalleEjercicio <> 15) and (DetalleEjercicio <> 16) then Error('Si Periodo Ejercicio es Trimestral, sólo puede seleccionar un trimestre en Detalle periodo Ejercicio');
                            end
                            else if PeriodoEjercicio = 1 then begin
                                if (DetalleEjercicio = 13) or (DetalleEjercicio = 14) or (DetalleEjercicio = 15) or (DetalleEjercicio = 16) then Error('Si Periodo Ejercicio es Mensual, sólo puede seleccionar un mes en Detalle periodo Ejercicio');
                            end;
                            // + 46478
                        end;
                    }
                    field(Result0; Result0)
                    {
                        ApplicationArea = All;
                        Caption = 'Resultado cero / sin actividad';
                    }
                    group("Tipo declaración")
                    {
                        Caption = 'Tipo declaración';

                        field(w_blnComplementaria; w_blnComplementaria)
                        {
                            ApplicationArea = All;
                            Caption = 'Complementaria';

                            trigger OnValidate()
                            begin
                                if not w_blnComplementaria then begin
                                    C39 := 0;
                                    C39NumJust := '';
                                end;
                            end;
                        }
                        field(C39; C39)
                        {
                            ApplicationArea = All;
                            Caption = 'Importe declaración complementaria';

                            trigger OnValidate()
                            begin
                                if C39 <> 0 then if not w_blnComplementaria then Error('Complementaria debe estar marcado para poder completar este campo');
                            end;
                        }
                        field(C39NumJust; C39NumJust)
                        {
                            ApplicationArea = All;
                            Caption = 'Nº justificante declaración complementaria';

                            trigger OnValidate()
                            begin
                                if C39NumJust <> '' then if not w_blnComplementaria then Error('Complementaria debe estar marcado para poder completar este campo');
                            end;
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
                        field(DomiciliacionIBAN; DomiciliacionIBAN)
                        {
                            ApplicationArea = All;
                            Caption = 'Domiciliación IBAN';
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

    trigger OnPostReport()
    begin
        // FILE - w_fileArchSalida.CLOSE;
        // FILE - FileManagement.DownloadToFile(ServerTempFileName, w_txtArchExt);
        w_dlgVentana.Close;
        //EJBw_fileArchSalida.blob.CreateInStream(W_fileInStream); //IBA NPC Pasar a BC14
        //IBA NPC Pasar a BC14 
        w_fileArchSalida.CreateInStream(W_fileInStream);
        GtextTofile := 'D115.ASC';
        DownloadFromStream(W_fileInStream, GtextDialogtitle, GtextTolder, GtextToFilter, GtextTofile)
    end;

    trigger OnPreReport()
    var
        RBMgt: Codeunit "File Management";
    begin
        CR := 13;
        LF := 10;
        w_dlgVentana.Open('Generando el fichero de la declaracion\' + 'Nombre fichero: #################1#\' + 'Retenciones:\' + '     Proveedor   #################2#\' + '     NIF:        #################3#\');
        w_dlgVentana.Update(1, w_txtArchExt);
        //if w_txtArchExt = '' then
        //    Error('Introduzca el path donde generar el fichero');
        if w_intEjercicio = 0 then Error('Introduzca el ejercicio del que quiere generar el fichero');
        if w_txtCIFNIF = '' then Error('Introduzca el NIF del declarante');
        if w_txtRazonSocial = '' then Error('Introduzca la Razón Social del declarante');
        if w_blnComplementaria then begin
            if C39NumJust = '' then Error('Introduzca el Número de justificante declaración complementaria');
            if C39 = 0 then Error('Introduzca el Importe declaración complementaria');
        end;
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
        RellenarBlancos(w_txtRazonSocial, 60);
        w_TtxtNumJustificante := Format(w_txtNumJustificante);
        if StrLen(w_TtxtNumJustificante) <> 13 then RellenarCeros(w_TtxtNumJustificante, 13);
        CalculaTxtDetalleEjercicio;
        if Result0 then begin
            RellenarCeros(C11txt, 15);
            RellenarCeros(C12txt, 15);
            RellenarCerosDecimales(C12txt, C12);
            RellenarCeros(C13txt, 15);
            RellenarCerosDecimales(C13txt, C13);
            RellenarCeros(C39txt, 15);
            RellenarCerosDecimales(C39txt, C39);
            RellenarCeros(C40txt, 15);
            RellenarCerosDecimales(C40txt, C40);
            if w_blnComplementaria then begin
                Complementaria := 'X';
                ComplementariaC := 'C';
            end
            else begin
                Complementaria := ' ';
                ComplementariaC := ' ';
            end;
            RellenarBlancos(C39NumJust, 13);
            RellenarBlancos(DomiciliacionIBAN, 34);
            RellenarBlancos(C9txt, 20);
            RellenarBlancos(ReservadoAEAT, 249);
            C56txt := '</T11501000>';
            Clear(TextoSalida22);
            RellenarBlancos(TextoSalida22, 70);
            Clear(TextoSalida24);
            RellenarBlancos(TextoSalida24, 4);
            w_txtTextoSalida := '<T1150' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + '<AUX>' + TextoSalida22 + '1.00' + TextoSalida24 + w_txtCIFNIF;
            Clear(TextoSalida25);
            RellenarBlancos(TextoSalida25, 213);
            w_txtTextoSalida2 := TextoSalida25 + '</AUX>';
            RellenarBlancos(C9txt, 20);
            RellenarCeros(CerosTxt, 83);
            RellenarBlancos(Completa1, 249);
            W_fileOutStream.WriteText(w_txtTextoSalida + w_txtTextoSalida2 + '<T11501000>' + ComplementariaC + 'N' + w_txtCIFNIF + w_txtRazonSocial + C9txt + w_txtEjercicio + DetalleEjercicioTxt + CerosTxt + '              ' + DomiciliacionIBAN + Completa1 + '</T11501000></T1150' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + CR + LF);
        end
        else begin
            Clear(TextoSalida22);
            RellenarBlancos(TextoSalida22, 70);
            Clear(TextoSalida24);
            RellenarBlancos(TextoSalida24, 4);
            w_txtTextoSalida := '<T1150' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + '<AUX>' + TextoSalida22 + '1.00' + TextoSalida24 + w_txtCIFNIF;
            Clear(TextoSalida25);
            RellenarBlancos(TextoSalida25, 213);
            w_txtTextoSalida2 := TextoSalida25 + '</AUX>';
        end;
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_txtArchExt: Text;
        w_intEjercicio: Integer;
        w_txtRazonSocial: Text[60];
        w_txtNumJustificante: Text[13];
        w_txtNumJustAnt: Text[13];
        w_blnComplementaria: Boolean;
        w_blnSustitutiva: Boolean;
        w_txtCIFNIF: Text[9];
        w_txtTelPersona: Text[9];
        w_txtNombrePersona: Text;
        w_dlgVentana: Dialog;
        //EJBw_fileArchSalida: Record TempBlob; //IBA NPC Pasar a BC14
        w_fileArchSalida: Codeunit "Temp Blob";
        W_fileOutStream: OutStream;
        W_fileInStream: InStream;
        w_txtEjercicio: Text[4];
        w_txtSoporte: Text[1];
        w_intTelefono: Text[9];
        w_TtxtNumJustificante: Text[13];
        w_txtDeclara: Text[2];
        w_TtxtNumJustAnt: Text[13];
        w_recDecla: Record "IBA.IRPF.Declaracion 190";
        w_intNumPercep: Integer;
        w_txtNumPercep: Text[9];
        w_DecImpPercepcion: Decimal;
        w_DecImpReten: Decimal;
        w_txtSigno: Text[1];
        w_txtDecimal: Text[3];
        w_txtEntero: Text[13];
        w_txtImpPercep: Text[15];
        w_txtImpRet: Text[15];
        w_txtImpPercep2: Text[13];
        w_txtImpRet2: Text[13];
        w_txtBlanco: Text[75];
        w_txtTextoSalida: Text[250];
        TextoSalida22: Text[250];
        TextoSalida23: Text[1];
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
        "Asce>33<65": Text[1];
        "Asce>33<65Ent": Text[1];
        AsceMovRed: Text[1];
        AsceMovRedEnt: Text[1];
        "Asce>65": Text[1];
        "Asce>65Ent": Text[1];
        AsceMen75: Text[1];
        AsceMen75Ent: Text[1];
        AsceMayorIgual75: Text[1];
        AsceMayorIgual75Ent: Text[1];
        Decimales: Text[2];
        NifCony: Text[9];
        ConvierteCaracteres: Codeunit "IBA.IRPF.ANSI to ASCII convert";
        AsciiStr: Text[250];
        AnsiStr: Text[250];
        CharVar: array[32] of Char;
        Blanco: Text[250];
        ServerTempFileName: Text[1024];
        FileManagement: Codeunit "File Management";
        Text10709: Label 'Path to export 340 file.';
        Result0: Boolean;
        PeriodoEjercicio: Option " ",Mensual,Trimestral;
        DetalleEjercicio: Option " ","01","02","03","04","05","06","07","08","09","10","11","12","1T","2T","3T","4T";
        DetalleEjercicioTxt: Text[2];
        TextoSalida24: Text[250];
        TextoSalida25: Text[213];
        DeclaracionIRPF: Record "IBA.IRPF.Declaracion 190";
        FechaInicio: Date;
        FechaFin: Date;
        MovRetencion: Record "IBA.IRPF.Mov. retencion";
        w_intTelefonomovil: Text[9];
        C11: Integer;
        C11txt: Text[15];
        C11Cif: Text[20];
        C12: Decimal;
        C12txt: Text[17];
        C13: Decimal;
        C13txt: Text[17];
        C20Cif: Text[20];
        C23Cif: Text[20];
        C38: Decimal;
        C38txt: Text[17];
        C39: Decimal;
        C39txt: Text[17];
        C39NumJust: Text[13];
        C40: Decimal;
        C40txt: Text[17];
        C51txt: Text[50];
        C56txt: Text[12];
        w_txtTextoSalida2: Text[250];
        w_txtTextoSalida3: Text[250];
        C9txt: Text[20];
        Complementaria: Text[1];
        ComplementariaC: Text[1];
        DomiciliacionIBAN: Text[34];
        ReservadoAEAT: Text[249];
        TiposPerceptor: Code[20];
        FiltroTipoPerceptor: Text[250];
        CerosTxt: Text[83];
        Completa1: Text[249];
        GtextDialogtitle: Label 'Declaración 115';
        GtextTolder: Label '';
        GtextToFilter: Label '';
        GtextTofile: Text;
        CR: Char;
        LF: Char;

    procedure RellenarCeros(var text: Text;
    long: Integer)
    begin
        while StrPos(text, '.') <> 0 do begin
            text := DelChr(text, '=', '.');
        end;
        while StrPos(text, ',') <> 0 do begin
            text := DelChr(text, '=', ',');
        end;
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

    procedure CalculaTxtDetalleEjercicio()
    begin
        case DetalleEjercicio of
            1:
                begin
                    DetalleEjercicioTxt := '01';
                    FechaInicio := DMY2Date(1, 1, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            2:
                begin
                    DetalleEjercicioTxt := '02';
                    FechaInicio := DMY2Date(1, 2, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            3:
                begin
                    DetalleEjercicioTxt := '03';
                    FechaInicio := DMY2Date(1, 3, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            4:
                begin
                    DetalleEjercicioTxt := '04';
                    FechaInicio := DMY2Date(1, 4, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            5:
                begin
                    DetalleEjercicioTxt := '05';
                    FechaInicio := DMY2Date(1, 5, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            6:
                begin
                    DetalleEjercicioTxt := '06';
                    FechaInicio := DMY2Date(1, 6, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            7:
                begin
                    DetalleEjercicioTxt := '07';
                    FechaInicio := DMY2Date(1, 7, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            8:
                begin
                    DetalleEjercicioTxt := '08';
                    FechaInicio := DMY2Date(1, 8, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            9:
                begin
                    DetalleEjercicioTxt := '09';
                    FechaInicio := DMY2Date(1, 9, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            10:
                begin
                    DetalleEjercicioTxt := '10';
                    FechaInicio := DMY2Date(1, 10, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            11:
                begin
                    DetalleEjercicioTxt := '11';
                    FechaInicio := DMY2Date(1, 11, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            12:
                begin
                    DetalleEjercicioTxt := '12';
                    FechaInicio := DMY2Date(1, 12, w_intEjercicio);
                    FechaFin := CalcDate('1M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            13:
                begin
                    DetalleEjercicioTxt := '1T';
                    FechaInicio := DMY2Date(1, 1, w_intEjercicio);
                    FechaFin := CalcDate('3M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            14:
                begin
                    DetalleEjercicioTxt := '2T';
                    FechaInicio := DMY2Date(1, 4, w_intEjercicio);
                    FechaFin := CalcDate('3M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            15:
                begin
                    DetalleEjercicioTxt := '3T';
                    FechaInicio := DMY2Date(1, 7, w_intEjercicio);
                    FechaFin := CalcDate('3M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
            16:
                begin
                    DetalleEjercicioTxt := '4T';
                    FechaInicio := DMY2Date(1, 10, w_intEjercicio);
                    FechaFin := CalcDate('3M', FechaInicio);
                    FechaFin := CalcDate('-1D', FechaFin);
                end;
        end;
    end;

    procedure RellenarCerosDecimales(var text: Text;
    valor: Decimal)
    var
        txtdecimales: Text[2];
        text1: Text;
    begin
        if valor <> 0 then begin
            if (valor - Round(valor, 1)) = 0 then begin
                text1 := text + '00';
                text := CopyStr(text1, 3, 17);
            end
            else begin
                if StrLen(Format(valor)) - StrPos(Format(valor), ',') = 1 then text1 := text + '0';
                text := CopyStr(text1, 2, 17);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeExecuteReport"(var p_Handled: Boolean)
    begin
    end;
}
