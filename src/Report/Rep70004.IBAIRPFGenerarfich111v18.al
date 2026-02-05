report 70004 "IBA.IRPF.Generar fich 111 v1.8"
{
    //ApplicationArea = All;
    Caption = 'Generación fichero mod. 111';
    //UsageCategory = Tasks;
    ProcessingOnly = true;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem("Integer";
        "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));

            trigger OnAfterGetRecord()
            begin
                Clear(MovRetencion);
                MovRetencion.SetCurrentKey("CIF/NIF", "Modo de percepcion M111-180", "Epigrafes modelo 111");
                MovRetencion.SetRange(MovRetencion."Fecha registro", FechaInicio, FechaFin);
                if MovRetencion.FindSet then begin
                    w_dlgVentana.Update(2, MovRetencion."No. proveedor");
                    w_dlgVentana.Update(3, MovRetencion."CIF/NIF");
                    C20Cif := MovRetencion."CIF/NIF";
                    C23Cif := MovRetencion."CIF/NIF";
                    repeat
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Dinerarias) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Rendimientos del trabajo") then begin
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
                        end;
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Especie) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Rendimientos del trabajo") then begin
                            if C14Cif <> MovRetencion."CIF/NIF" then begin
                                C14 += 1;
                                C14Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C14 = 0 then C14 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C15 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C15 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C15 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C15 += MovRetencion."Base retencion (DL)";
                            end;
                            C16 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Dinerarias) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Rendimientos AE") then begin
                            if C17Cif <> MovRetencion."CIF/NIF" then begin
                                C17 += 1;
                                C17Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C17 = 0 then C17 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C18 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C18 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C18 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C18 += MovRetencion."Base retencion (DL)";
                            end;
                            C19 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Especie) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Rendimientos AE") then begin
                            if C20Cif <> MovRetencion."CIF/NIF" then begin
                                C20 += 1;
                                C20Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C20 = 0 then C20 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C21 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C21 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C21 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C21 += MovRetencion."Base retencion (DL)";
                            end;
                            C22 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Dinerarias) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Premios juegos") then begin
                            if C23Cif <> MovRetencion."CIF/NIF" then begin
                                C23 += 1;
                                C23Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C23 = 0 then C23 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C24 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C24 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C24 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C24 += MovRetencion."Base retencion (DL)";
                            end;
                            C25 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Especie) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Premios juegos") then begin
                            if C26Cif <> MovRetencion."CIF/NIF" then begin
                                C26 += 1;
                                C26Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C26 = 0 then C26 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C27 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C27 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C27 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C27 += MovRetencion."Base retencion (DL)";
                            end;
                            C28 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Dinerarias) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Ganancias patrimoniales") then begin
                            if C29Cif <> MovRetencion."CIF/NIF" then begin
                                C29 += 1;
                                C29Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C29 = 0 then C29 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C30 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C30 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C30 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C30 += MovRetencion."Base retencion (DL)";
                            end;
                            C31 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                        if (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Especie) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Ganancias patrimoniales") then begin
                            if C32Cif <> MovRetencion."CIF/NIF" then begin
                                C32 += 1;
                                C32Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C32 = 0 then C32 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C33 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C33 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C33 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C33 += MovRetencion."Base retencion (DL)";
                            end;
                            C34 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                        if ((MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Especie) or (MovRetencion."Modo de percepcion M111-180" = MovRetencion."Modo de percepcion M111-180"::Dinerarias)) and (MovRetencion."Epigrafes modelo 111" = MovRetencion."Epigrafes modelo 111"::"Contraprestaciones drchos. imagen") then begin
                            if C35Cif <> MovRetencion."CIF/NIF" then begin
                                C35 += 1;
                                C35Cif := MovRetencion."CIF/NIF";
                            end
                            else begin
                                if C35 = 0 then C35 := 1;
                            end;
                            if (MovRetencion."Importe retencion (DL)" > 0) then begin
                                if (MovRetencion."Base retencion (DL)" > 0) then
                                    C36 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C36 += MovRetencion."Base retencion (DL)";
                            end
                            else begin //RETENCIÓN ES NEGATIVA
                                if (MovRetencion."Base retencion (DL)" < 0) then
                                    C36 += (-1 * MovRetencion."Base retencion (DL)")
                                else
                                    C36 += MovRetencion."Base retencion (DL)";
                            end;
                            C37 += (-1 * MovRetencion."Importe retencion (DL)");
                        end;
                    until MovRetencion.Next = 0;
                end;
                if (C12 = 0) and (C13 = 0) then C11 := 0;
                if (C15 = 0) and (C16 = 0) then C14 := 0;
                if (C18 = 0) and (C19 = 0) then C17 := 0;
                if (C21 = 0) and (C22 = 0) then C20 := 0;
                if (C24 = 0) and (C25 = 0) then C23 := 0;
                if (C27 = 0) and (C28 = 0) then C26 := 0;
                if (C30 = 0) and (C31 = 0) then C29 := 0;
                if (C33 = 0) and (C34 = 0) then C32 := 0;
                if (C36 = 0) and (C37 = 0) then C35 := 0;
                C11txt := Format(C11);
                RellenarCeros(C11txt, 8);
                C12txt := Format(C12);
                RellenarCeros(C12txt, 15);
                RellenarCerosDecimales(C12txt, C12);
                C13txt := Format(C13);
                RellenarCeros(C13txt, 15);
                RellenarCerosDecimales(C13txt, C13);
                C14txt := Format(C14);
                RellenarCeros(C14txt, 8);
                C15txt := Format(C15);
                RellenarCeros(C15txt, 15);
                RellenarCerosDecimales(C15txt, C15);
                C16txt := Format(C16);
                RellenarCeros(C16txt, 15);
                RellenarCerosDecimales(C16txt, C16);
                C17txt := Format(C17);
                RellenarCeros(C17txt, 8);
                C18txt := Format(C18);
                RellenarCeros(C18txt, 15);
                RellenarCerosDecimales(C18txt, C18);
                C19txt := Format(C19);
                RellenarCeros(C19txt, 15);
                RellenarCerosDecimales(C19txt, C19);
                C20txt := Format(C20);
                RellenarCeros(C20txt, 8);
                C21txt := Format(C21);
                RellenarCeros(C21txt, 15);
                RellenarCerosDecimales(C21txt, C21);
                C22txt := Format(C22);
                RellenarCeros(C22txt, 15);
                RellenarCerosDecimales(C22txt, C22);
                C23txt := Format(C23);
                RellenarCeros(C23txt, 8);
                C24txt := Format(C24);
                RellenarCeros(C24txt, 15);
                RellenarCerosDecimales(C24txt, C24);
                C25txt := Format(C25);
                RellenarCeros(C25txt, 15);
                RellenarCerosDecimales(C25txt, C25);
                C26txt := Format(C26);
                RellenarCeros(C26txt, 8);
                C27txt := Format(C27);
                RellenarCeros(C27txt, 15);
                RellenarCerosDecimales(C27txt, C27);
                C28txt := Format(C28);
                RellenarCeros(C28txt, 15);
                RellenarCerosDecimales(C28txt, C28);
                C29txt := Format(C29);
                RellenarCeros(C29txt, 8);
                C30txt := Format(C30);
                RellenarCeros(C30txt, 15);
                RellenarCerosDecimales(C30txt, C30);
                C31txt := Format(C31);
                RellenarCeros(C31txt, 15);
                RellenarCerosDecimales(C31txt, C31);
                C32txt := Format(C32);
                RellenarCeros(C32txt, 8);
                C33txt := Format(C33);
                RellenarCeros(C33txt, 15);
                RellenarCerosDecimales(C33txt, C33);
                C34txt := Format(C34);
                RellenarCeros(C34txt, 15);
                RellenarCerosDecimales(C34txt, C34);
                C35txt := Format(C35);
                RellenarCeros(C35txt, 8);
                C36txt := Format(C36);
                RellenarCeros(C36txt, 15);
                RellenarCerosDecimales(C36txt, C36);
                C37txt := Format(C37);
                RellenarCeros(C37txt, 15);
                RellenarCerosDecimales(C37txt, C37);
                C38 := C13 + C16 + C19 + C22 + C25 + C28 + C31 + C34 + C37;
                C38txt := Format(C38);
                RellenarCeros(C38txt, 15);
                RellenarCerosDecimales(C38txt, C38);
                C39txt := Format(C39);
                RellenarCeros(C39txt, 15);
                RellenarCerosDecimales(C39txt, C39);
                C40 := C38 - C39;
                C40txt := Format(C40);
                RellenarCeros(C40txt, 15);
                RellenarCerosDecimales(C40txt, C40);
                RellenarBlancos(C41txt, 34);
                RellenarBlancos(C42txt, 4);
                RellenarBlancos(C43txt, 2);
                RellenarBlancos(C44txt, 10);
                if w_blnComplementaria then begin
                    C45txt := 'X';
                    C46txt := C39NumJust;
                    RellenarBlancos(C46txt, 13);
                end
                else begin
                    C45txt := ' ';
                    RellenarBlancos(C46txt, 13);
                end;
                RellenarBlancos(C47txt, 16);
                C48txt := w_txtNombrePersona;
                RellenarBlancos(C48txt, 100);
                C49txt := w_txtTelPersona;
                RellenarBlancos(C49txt, 9);
                C50txt := w_intTelefonomovil;
                RellenarBlancos(C50txt, 9);
                RellenarBlancos(C51txt, 50);
                RellenarBlancos(C52txt, 13);
                RellenarBlancos(C53txt, 1);
                RellenarBlancos(C54txt, 1);
                RellenarBlancos(C55txt, 250);
                RellenarBlancos(C55txtbis, 209);
                C56txt := '</T11101>';
                RellenarBlancos(C57txt, 250);
                RellenarBlancos(C57txtbis, 139);
                RellenarBlancos(C58txt, 13);
                W_fileOutStream.WriteText(w_txtTextoSalida + TextoSalida22 + '<T11101000> I' + w_txtCIFNIF + w_txtRazonSocial + Nombre + w_txtEjercicio + DetalleEjercicioTxt + C11txt + C12txt + C13txt + C14txt + C15txt + C16txt + C17txt + C18txt + C19txt + C20txt + C21txt + C22txt + C23txt + C24txt + C25txt + C26txt + C27txt + C28txt + C29txt + C30txt + C31txt + C32txt + C33txt + C34txt + C35txt + C36txt + C37txt + C38txt + C39txt + C40txt + C45txt + C46txt + ' ' + C41txt + C57txt + C57txtbis + C58txt + '</T11101000>' + '</T1110' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + CR + LF);
            end;

            trigger OnPreDataItem()
            begin
                if Result0 then CurrReport.Break;
            end;
        }
    }
    requestpage
    {
        SaveValues = true;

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
                    field(Result0; Result0)
                    {
                        ApplicationArea = All;
                        Caption = 'Resultado cero / sin actividad';
                    }
                    field(PeriodoEjercicio; PeriodoEjercicio)
                    {
                        ApplicationArea = All;
                        Caption = 'Periodo Ejercicio';

                        trigger OnValidate()
                        begin
                            DetalleEjercicio := 0;
                        end;
                    }
                    field(DetalleEjercicio; DetalleEjercicio)
                    {
                        ApplicationArea = All;
                        Caption = 'Detalle periodo Ejercicio';

                        trigger OnValidate()
                        begin
                            if PeriodoEjercicio = 2 then begin
                                if (DetalleEjercicio <> 13) and (DetalleEjercicio <> 14) and (DetalleEjercicio <> 15) and (DetalleEjercicio <> 16) then Error('Si Periodo Ejercicio es Trimestral, sólo puede seleccionar un trimestre en Detalle periodo Ejercicio');
                            end
                            else if PeriodoEjercicio = 1 then begin
                                if (DetalleEjercicio = 13) or (DetalleEjercicio = 14) or (DetalleEjercicio = 15) or (DetalleEjercicio = 16) then Error('Si Periodo Ejercicio es Mensual, sólo puede seleccionar un mes en Detalle periodo Ejercicio');
                            end;
                        end;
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
                        field(Nombre; Nombre)
                        {
                            ApplicationArea = All;
                            Caption = 'Nombre';
                        }
                        field(C41txt; C41txt)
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
        GtextTofile := 'D111.ASC';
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
        if (Nombre <> '') and (w_txtRazonSocial = '') then Error('Si ha completado Nombre, es obligatorio completar Razón social');
        if w_blnComplementaria then begin
            if C39NumJust = '' then Error('Introduzca el Número de justificante declaración complementaria');
            if C39 = 0 then Error('Introduzca el Importe declaración complementaria');
        end;
        // FILE - ServerTempFileName := RBMgt.ServerTempFileName('txt');
        //EJB Clear(w_fileArchSalida);
        // FILE - w_fileArchSalida.TEXTMODE := true;
        // FILE - w_fileArchSalida.WRITEMODE := true;
        // FILE - w_fileArchSalida.CREATE(ServerTempFileName);
        //EJBw_fileArchSalida.Blob.CreateOutStream(W_fileOutStream); //SGP comentado paso a SaaS //IBA NPC Pasar a BC14
        //IBA NPC Pasar a BC14 
        ServerTempFileName := 'IBAIRF.txt';//lbc
        w_fileArchSalida.CreateOutStream(W_fileOutStream);//SGP//lbc

        w_txtEjercicio := Format(w_intEjercicio);
        if StrLen(w_txtEjercicio) <> 4 then Error('Debe introducir los 4 dígitos en el ejercicio');
        RellenarCeros(w_txtCIFNIF, 9);
        RellenarBlancos(w_txtRazonSocial, 60);
        RellenarBlancos(Nombre, 20);
        w_TtxtNumJustificante := Format(w_txtNumJustificante);
        if StrLen(w_TtxtNumJustificante) <> 13 then RellenarCeros(w_TtxtNumJustificante, 13);
        CalculaTxtDetalleEjercicio;
        RellenarBlancos(C8txt, 70);
        C9txt := '1.08';
        RellenarBlancos(C10txt, 4);
        RellenarBlancos(C12txtbis, 213);
        if Result0 then begin
            w_txtTextoSalida := '<T1110' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + '<AUX>' + C8txt + C9txt + C10txt + w_txtCIFNIF;
            Clear(TextoSalida22);
            TextoSalida22 := C12txtbis + '</AUX>';
            RellenarCeros(CerosTxt1, 250);
            RellenarCeros(CerosTxt2, 180);
            RellenarBlancos(C57txt, 250);
            RellenarBlancos(C57txtbis, 139);
            RellenarBlancos(C58txt, 13);
            W_fileOutStream.WriteText(w_txtTextoSalida + TextoSalida22 + '<T11101000> N' + w_txtCIFNIF + w_txtRazonSocial + Nombre + w_txtEjercicio + DetalleEjercicioTxt + CerosTxt1 + CerosTxt2 + '              ' + C41txt + C57txt + C57txtbis + C58txt + '</T11101000>' + '</T1110' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + CR + LF);
        end
        else begin
            w_txtTextoSalida := '<T1110' + w_txtEjercicio + DetalleEjercicioTxt + '0000>' + '<AUX>' + C8txt + C9txt + C10txt + w_txtCIFNIF;
            Clear(TextoSalida22);
            TextoSalida22 := C12txtbis + '</AUX>';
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
        //w_fileArchSalida: Record TempBlob; //IBA NPC Pasar a BC14
        //IBA NPC Pasar a BC14
        w_fileArchSalida: codeunit "Temp Blob";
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
        TextoSalida25: Text[21];
        DeclaracionIRPF: Record "IBA.IRPF.Declaracion 190";
        FechaInicio: Date;
        FechaFin: Date;
        MovRetencion: Record "IBA.IRPF.Mov. retencion";
        w_intTelefonomovil: Text[9];
        C11: Integer;
        C11txt: Text[8];
        C11Cif: Text[20];
        C12: Decimal;
        C12txt: Text[17];
        C13: Decimal;
        C13txt: Text[17];
        C14: Integer;
        C14txt: Text[8];
        C14Cif: Text[20];
        C15: Decimal;
        C15txt: Text[17];
        C16: Decimal;
        C16txt: Text[17];
        C17: Integer;
        C17txt: Text[8];
        C17Cif: Text[20];
        C18: Decimal;
        C18txt: Text[17];
        C19: Decimal;
        C19txt: Text[17];
        C20: Integer;
        C20txt: Text[8];
        C20Cif: Text[20];
        C21: Decimal;
        C21txt: Text[17];
        C22: Decimal;
        C22txt: Text[17];
        C23: Integer;
        C23txt: Text[8];
        C23Cif: Text[20];
        C24: Decimal;
        C24txt: Text[17];
        C25: Decimal;
        C25txt: Text[17];
        C26: Integer;
        C26txt: Text[8];
        C26Cif: Text[20];
        C27: Decimal;
        C27txt: Text[17];
        C28: Decimal;
        C28txt: Text[17];
        C29: Integer;
        C29txt: Text[8];
        C29Cif: Text[20];
        C30: Decimal;
        C30txt: Text[17];
        C31: Decimal;
        C31txt: Text[17];
        C32: Integer;
        C32txt: Text[8];
        C32Cif: Text[20];
        C33: Decimal;
        C33txt: Text[17];
        C34: Decimal;
        C34txt: Text[17];
        C35: Integer;
        C35txt: Text[8];
        C35Cif: Text[20];
        C36: Decimal;
        C36txt: Text[17];
        C37: Decimal;
        C37txt: Text[17];
        C38: Decimal;
        C38txt: Text[17];
        C39: Decimal;
        C39txt: Text[17];
        C39NumJust: Text[13];
        C40: Decimal;
        C40txt: Text[17];
        C41txt: Text[34];
        C42txt: Text[4];
        C43txt: Text[2];
        C44txt: Text[10];
        C45txt: Text[1];
        C46txt: Text[13];
        C47txt: Text[16];
        C48txt: Text;
        C49txt: Text[9];
        C50txt: Text[9];
        C51txt: Text[50];
        C52txt: Text[13];
        C53txt: Text[1];
        C54txt: Text[1];
        C55txt: Text[250];
        C55txtbis: Text[209];
        C56txt: Text[9];
        C8txt: Text[70];
        C9txt: Text[4];
        C10txt: Text[4];
        C12txtbis: Text[213];
        Nombre: Text[20];
        C57txt: Text[250];
        C57txtbis: Text[139];
        C58txt: Text[13];
        CerosTxt1: Text[250];
        CerosTxt2: Text[180];
        GtextDialogtitle: Label 'Declaración 111';
        GtextTolder: Label '';
        GtextToFilter: Label '';
        GtextTofile: Text;
        CR: char;
        LF: char;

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

    procedure CalculaDatosAdicionales()
    begin
        if RProveedor."IBA.IRPF.Fecha valid. Cr.no r." <> 0D then
            AñoNac := Format(RProveedor."IBA.IRPF.Fecha valid. Cr.no r.", 0, '<Year4>')
        else
            AñoNac := '0000';
        case RProveedor."IBA.IRPF.Entidad" of
            0:
                begin
                    SituacionF := '0';
                end;
            1:
                begin
                    SituacionF := '1';
                end;
            2:
                begin
                    SituacionF := '2';
                end;
            3:
                begin
                    SituacionF := '3';
                end;
        end;
        SituacionF := '0';
        //Nuevo.
        RellenarBlancos(NifCony, 9);
        RellenarCeros(Disca, 1);
        RellenarCeros(Prolong, 1);
        RellenarCeros(Rela, 1);
        RellenarCeros(Movili, 1);
        RellenarCeros(Reduc, 13);
        RellenarCeros(Pension, 13);
        RellenarCeros(Anualidad, 13);
        RellenarCeros(Menor3, 1);
        RellenarCeros(Menor3PorEntero, 1);
        RellenarCeros(Resto, 2);
        RellenarCeros(RestoPorEntero, 2);
        RellenarCeros("Disca>33<65", 2);
        RellenarCeros("Disca>33<65Ent", 2);
        RellenarCeros(DiscaMovRed, 2);
        RellenarCeros(DiscaMovRedEnt, 2);
        RellenarCeros("Disca>65", 2);
        RellenarCeros("Disca>65Ent", 2);
        RellenarCeros(AsceMen75, 1);
        RellenarCeros(AsceMen75Ent, 1);
        RellenarCeros(AsceMayorIgual75, 1);
        RellenarCeros(AsceMayorIgual75Ent, 1);
        RellenarCeros("Asce>33<65", 1);
        RellenarCeros("Asce>33<65Ent", 1);
        RellenarCeros(AsceMovRed, 1);
        RellenarCeros(AsceMovRedEnt, 1);
        RellenarCeros("Asce>65", 1);
        RellenarCeros("Asce>65Ent", 1);
        w_txtDatosAdicionales := AñoNac + SituacionF + NifCony + Disca + Rela + Prolong + Movili + Reduc + GastosDeducibles + Pension + Anualidad + Menor3 + Menor3PorEntero + Resto + RestoPorEntero + "Disca>33<65" + "Disca>33<65Ent" + DiscaMovRed + DiscaMovRedEnt + "Disca>65" + "Disca>65Ent" + AsceMen75 + AsceMen75Ent + AsceMayorIgual75 + AsceMayorIgual75Ent + "Asce>33<65" + "Asce>33<65Ent" + AsceMovRed + AsceMovRedEnt + "Asce>65" + "Asce>65Ent";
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
        AsciiStr := 'ÇüéâäàåçÓëèïîìÄÅÉæÆôöòûùÿÖÜ¢£¥ƒáíóúñÑªº¿¬½¼¡«»¦¦¦¦¦…†‡ˆ¦¦++Ž++--+-+–—++--¦-+';
        AsciiStr := AsciiStr + 'Ÿ¨©­®¯i´¸¹++¦_¦ÃØÓßËÌÍÎµÏÐÒÓÔÕ×ØÙÚ±=ÝÞã÷ð°õ·øý²¦ ';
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
        AnsiStr := '—ýÒËÍÓÎÏÓÔÐÙØÕ' + Format(CharVar[1]) + Format(CharVar[2]) + Format(CharVar[3]) + 'µ–Þ÷' + Format(CharVar[4]);
        AnsiStr := AnsiStr + 'øõ ´' + Format(CharVar[5]) + '°ú¹¸âß×Ý·±©¬' + Format(CharVar[6]) + Format(CharVar[7]);
        AnsiStr := AnsiStr + '«¼' + Format(CharVar[8]) + 'í½' + Format(CharVar[9]) + '___ªª' + Format(CharVar[10]) + Format(CharVar[11]);
        AnsiStr := AnsiStr + Format(CharVar[12]) + 'ªª++óÑ++--+-+Ì' + Format(CharVar[13]) + '++--ª-+ñÚ¨';
        AnsiStr := AnsiStr + Format(CharVar[14]) + Format(CharVar[15]) + Format(CharVar[16]) + 'i' + Format(CharVar[17]) + Format(CharVar[18]);
        AnsiStr := AnsiStr + 'Ÿ++__ª' + Format(CharVar[19]) + Format(CharVar[20]) + '®' + Format(CharVar[21]) + '¯­ã';
        AnsiStr := AnsiStr + Format(CharVar[22]) + '…' + Format(CharVar[23]) + 'Ã' + Format(CharVar[24]) + Format(CharVar[25]);
        AnsiStr := AnsiStr + Format(CharVar[26]) + '²¦»' + Format(CharVar[27]) + '¡' + Format(CharVar[28]) + '=Ž†ºðˆ' + Format(CharVar[29]);
        AnsiStr := AnsiStr + '¿‡' + Format(CharVar[30]) + Format(CharVar[31]) + Format(CharVar[32]) + '_ ';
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
        posicion: Integer;
        longitud: Integer;
    begin
        if valor <> 0 then begin
            if (valor - Round(valor, 1)) = 0 then begin
                text := text + '00';
            end
            else begin
                longitud := StrLen(Format(valor));
                posicion := StrPos(Format(valor), ',');
                if (longitud - posicion = 1) then
                    text := '0' + text + '0'
                else
                    text := '00' + text;
            end;
        end
        else begin
            text := '00' + text;
        end;
    end;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeExecuteReport"(var p_Handled: Boolean)
    begin
    end;
}
