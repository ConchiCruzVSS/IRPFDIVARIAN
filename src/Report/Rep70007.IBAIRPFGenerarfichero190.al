report 70007 "IBA.IRPF.Generar fichero 190"
{
    //ApplicationArea = All;
    Caption = 'Generación fichero mod. 190';
    //UsageCategory = Tasks;
    ProcessingOnly = true;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem("Declaración 111-190 IRPF";
        "IBA.IRPF.Declaracion 190")
        {
            RequestFilterFields = "Tipo perceptor";

            trigger OnPreDataItem()
            begin
                "Declaración 111-190 IRPF".SetCurrentKey("NIF Perceptor", Ejercicio, "Clave percepcion", Subclave, "Modo de percepcion M111-190");
                "Declaración 111-190 IRPF".SetRange(Ejercicio, w_intEjercicio);
                "Declaración 111-190 IRPF".SetFilter("Percepcion integra", '<>%1', 0);
                if "Declaración 111-190 IRPF".GetFilter("Tipo perceptor") = '' then Error('Debe indicar tipo de perceptor para generar el fichero');
            end;

            trigger OnAfterGetRecord()
            var
                w_txtNifPerceptor: Text[9];
                w_txtNifRepre: Text[9];
                w_txtNombre: Text[40];
                w_txtClave: Text[1];
                w_txtSignoEspecie: Text[30];
                w_txtValoracion: Text[13];
            begin
                Declara190Temp.reset;
                Declara190Temp.SetCurrentKey("NIF Perceptor", Ejercicio, "Clave percepcion", Subclave, "Modo de percepcion M111-190");
                Declara190Temp.SetRange(Declara190Temp."NIF Perceptor", "Declaración 111-190 IRPF"."NIF Perceptor");
                Declara190Temp.SetRange(Declara190Temp.Ejercicio, "Declaración 111-190 IRPF".Ejercicio);
                Declara190Temp.SetRange(Declara190Temp."Clave percepcion", "Declaración 111-190 IRPF"."Clave percepcion");
                Declara190Temp.SetRange(Declara190Temp.Subclave, "Declaración 111-190 IRPF".Subclave);
                if Declara190Temp.FindFirst then begin
                    Declara190Temp."Percepcion integra" += "Declaración 111-190 IRPF"."Percepcion integra";
                    Declara190Temp."Retenciones practicadas" += "Declaración 111-190 IRPF"."Retenciones practicadas";
                    Declara190Temp."Seguridad social" += "Declaración 111-190 IRPF"."Seguridad social";
                    Declara190Temp.Modify;
                end
                else begin
                    Declara190Temp."NIF Perceptor" := "Declaración 111-190 IRPF"."NIF Perceptor";
                    Declara190Temp.Ejercicio := "Declaración 111-190 IRPF".Ejercicio;
                    Declara190Temp."Cod. proveedor" := "Declaración 111-190 IRPF"."Cod. proveedor";
                    Declara190Temp."Clave percepcion" := "Declaración 111-190 IRPF"."Clave percepcion";
                    Declara190Temp."Tipo perceptor" := "Declaración 111-190 IRPF"."Tipo perceptor";
                    Declara190Temp."Epigrafes modelo 111" := "Declaración 111-190 IRPF"."Epigrafes modelo 111";
                    Declara190Temp."Modo de percepcion M111-190" := "Declaración 111-190 IRPF"."Modo de percepcion M111-190";
                    Declara190Temp."Tipo movimiento" := "Declaración 111-190 IRPF"."Tipo movimiento";
                    Declara190Temp."No. linea" := "Declaración 111-190 IRPF"."No. linea";
                    Declara190Temp."NIF Retenedor" := "Declaración 111-190 IRPF"."NIF Retenedor";
                    Declara190Temp."NIF Representante legal" := "Declaración 111-190 IRPF"."NIF Representante legal";
                    Declara190Temp."Apellidos y nombre" := "Declaración 111-190 IRPF"."Apellidos y nombre";
                    Declara190Temp.Provincia := "Declaración 111-190 IRPF".Provincia;
                    Declara190Temp.Subclave := "Declaración 111-190 IRPF".Subclave;
                    Declara190Temp."Percepcion integra" := "Declaración 111-190 IRPF"."Percepcion integra";
                    Declara190Temp."Retenciones practicadas" := "Declaración 111-190 IRPF"."Retenciones practicadas";
                    Declara190Temp."Ceuta o Melilla" := "Declaración 111-190 IRPF"."Ceuta o Melilla";
                    Declara190Temp."Cod. provincia" := "Declaración 111-190 IRPF"."Cod. provincia";
                    Declara190Temp.Signo := "Declaración 111-190 IRPF".Signo;
                    Declara190Temp."Fecha presentacion" := "Declaración 111-190 IRPF"."Fecha presentacion";
                    Declara190Temp."Seguridad social" := "Declaración 111-190 IRPF"."Seguridad social";
                    Declara190Temp."% Retencion" := "Declaración 111-190 IRPF"."% Retencion";
                    Declara190Temp."Fecha devengo" := "Declaración 111-190 IRPF"."Fecha devengo";
                    Declara190Temp."No residente" := "Declaración 111-190 IRPF"."No residente";
                    Declara190Temp."% Retencion recursos" := "Declaración 111-190 IRPF"."% Retencion recursos";
                    Declara190Temp."Importe percepcion dec" := "Declaración 111-190 IRPF"."Importe percepcion dec";
                    Declara190Temp."Importe retencion dec" := "Declaración 111-190 IRPF"."Importe retencion dec";
                    Declara190Temp.Insert;
                end;
            end;

            trigger OnPostDataItem()
            var
                w_txtNifPerceptor: Text[9];
                w_txtNifRepre: Text[9];
                w_txtNombre: Text[40];
                w_txtClave: Text[1];
                w_txtSignoEspecie: Text[30];
                w_txtValoracion: Text[13];
                locTextInability: Text[67];
            begin
                //Clear(Declara190Temp);
                Declara190Temp.reset;
                Declara190Temp.SetCurrentKey("NIF Perceptor", Ejercicio, "Clave percepcion", "Modo de percepcion M111-190");
                //if Declara190Temp.FindFirst then;
                if Declara190Temp.FindSet() then begin
                    repeat
                        Clear(PIDinerarias);
                        Clear(RPDinerarias);
                        Clear(PIEspecie);
                        Clear(RPEspecie);
                        Clear(SegSocial);
                        //DINERARIAS
                        Clear(Declara190);
                        Declara190.SetCurrentKey("NIF Perceptor", Ejercicio, "Clave percepcion", Subclave, "Modo de percepcion M111-190");
                        Declara190.SetRange(Declara190."NIF Perceptor", Declara190Temp."NIF Perceptor");
                        Declara190.SetRange(Declara190.Ejercicio, Declara190Temp.Ejercicio);
                        Declara190.SetRange(Declara190."Clave percepcion", Declara190Temp."Clave percepcion");
                        Declara190.SetRange(Declara190.Subclave, Declara190Temp.Subclave);
                        Declara190.SetRange(Declara190."Modo de percepcion M111-190", Declara190."Modo de percepcion M111-190"::Dinerarias);
                        if Declara190.FindSet then begin
                            repeat
                                PIDinerarias += Declara190."Percepcion integra";
                                RPDinerarias += Declara190."Retenciones practicadas";
                            until Declara190.Next = 0;
                        end;
                        //ESPECIE
                        Clear(Declara190);
                        Declara190.SetCurrentKey("NIF Perceptor", Ejercicio, "Clave percepcion", Subclave, "Modo de percepcion M111-190");
                        Declara190.SetRange(Declara190."NIF Perceptor", Declara190Temp."NIF Perceptor");
                        Declara190.SetRange(Declara190.Ejercicio, Declara190Temp.Ejercicio);
                        Declara190.SetRange(Declara190."Clave percepcion", Declara190Temp."Clave percepcion");
                        Declara190.SetRange(Declara190.Subclave, Declara190Temp.Subclave);
                        Declara190.SetRange(Declara190."Modo de percepcion M111-190", Declara190."Modo de percepcion M111-190"::Especie);
                        if Declara190.FindSet then begin
                            repeat
                                PIEspecie += Declara190."Percepcion integra";
                                RPEspecie += Declara190."Retenciones practicadas";
                            until Declara190.Next = 0;
                        end;
                        SegSocial := "Seguridad social";
                        w_dlgVentana.Update(2, Declara190Temp."Cod. proveedor");
                        w_dlgVentana.Update(3, Declara190Temp."NIF Perceptor");
                        w_dlgVentana.Update(4, Declara190Temp."Clave percepcion");
                        if Declara190Temp."Percepcion integra" <> 0 then begin
                            if StrLen(Declara190Temp."NIF Perceptor") > 9 then
                                w_txtNifPerceptor := CopyStr(Declara190Temp."NIF Perceptor", 1, 9)
                            else
                                w_txtNifPerceptor := Declara190Temp."NIF Perceptor";
                            RellenarCeros(w_txtNifPerceptor, 9);
                            Clear(w_txtNifRepre);
                            if Declara190Temp."NIF Representante legal" <> '' then begin
                                w_txtNifRepre := CopyStr(Declara190Temp."NIF Representante legal", 1, 9)
                            end
                            else
                                RellenarBlancos(w_txtNifRepre, 9);
                            if StrLen(Declara190Temp."Apellidos y nombre") <= 40 then
                                w_txtNombre := Declara190Temp."Apellidos y nombre"
                            else
                                w_txtNombre := CopyStr(Declara190Temp."Apellidos y nombre", 1, 40);
                            w_txtNombre := ConvertStr(w_txtNombre, 'Ññ', 'Nn');
                            RellenarBlancos(w_txtNombre, 40);
                            if RProveedor.Get("Declaración 111-190 IRPF"."Cod. proveedor") then begin
                                if RProveedor."Post Code" <> '' then
                                    CodPostal := CopyStr(RProveedor."Post Code", 1, 2)
                                else
                                    CodPostal := '';
                            end
                            else if Recurso.Get("Declaración 111-190 IRPF"."Cod. proveedor") then begin
                                if Recurso."Post Code" <> '' then
                                    CodPostal := CopyStr(Recurso."Post Code", 1, 2)
                                else
                                    CodPostal := '';
                            end;
                            if StrLen(Declara190Temp."Clave percepcion") > 1 then
                                w_txtClave := CopyStr(Declara190Temp."Clave percepcion", 1, 1)
                            else
                                w_txtClave := Declara190Temp."Clave percepcion";
                            if Declara190Temp.Subclave = '' then
                                RellenarCeros(Declara190Temp.Subclave, 2)
                            else if StrLen(Declara190Temp.Subclave) = 1 then
                                RellenarCeros(Declara190Temp.Subclave, 2)
                            else
                                Declara190Temp.Subclave := CopyStr(Declara190Temp.Subclave, 1, 2);
                            if Signo = '' then RellenarBlancos(Signo, 1);
                            w_txtDecimal := Format(PIDinerarias, 3, '<Decimals>');
                            if StrPos(w_txtDecimal, ',') = 1 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                            else if StrPos(w_txtDecimal, ',') = 2 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                            else
                                w_txtDecimal := '00';
                            w_txtEntero := Format(PIDinerarias, 11, '<Integer>');
                            w_txtImpPercep2 := w_txtEntero + w_txtDecimal;
                            QuitarBlancos(w_txtImpPercep2);
                            RellenarCeros(w_txtImpPercep2, 13);
                            w_txtDecimal := Format(RPDinerarias, 3, '<Decimals>');
                            if StrPos(w_txtDecimal, ',') = 1 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                            else if StrPos(w_txtDecimal, ',') = 2 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                            else
                                w_txtDecimal := '00';
                            w_txtEntero := Format(RPDinerarias, 11, '<Integer>');
                            w_txtImpRet2 := w_txtEntero + w_txtDecimal;
                            QuitarBlancos(w_txtImpRet2);
                            RellenarCeros(w_txtImpRet2, 13);
                            //PERCEPCIONES EN ESPECIE
                            w_txtDecimal := Format(PIEspecie, 3, '<Decimals>');
                            if StrPos(w_txtDecimal, ',') = 1 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                            else if StrPos(w_txtDecimal, ',') = 2 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                            else
                                w_txtDecimal := '00';
                            w_txtEntero := Format(PIEspecie, 11, '<Integer>');
                            w_txtImpPercep3 := w_txtEntero + w_txtDecimal;
                            QuitarBlancos(w_txtImpPercep3);
                            RellenarCeros(w_txtImpPercep3, 13);
                            w_txtDecimal := Format(RPEspecie, 3, '<Decimals>');
                            if StrPos(w_txtDecimal, ',') = 1 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                            else if StrPos(w_txtDecimal, ',') = 2 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                            else
                                w_txtDecimal := '00';
                            w_txtEntero := Format(RPEspecie, 11, '<Integer>');
                            w_txtImpRet3 := w_txtEntero + w_txtDecimal;
                            QuitarBlancos(w_txtImpRet3);
                            RellenarCeros(w_txtImpRet3, 13);
                            w_txtDecimal := Format(SegSocial, 3, '<Decimals>');
                            if StrPos(w_txtDecimal, ',') = 1 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                            else if StrPos(w_txtDecimal, ',') = 2 then
                                w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                            else
                                w_txtDecimal := '00';
                            w_txtEntero := Format(SegSocial, 11, '<Integer>');
                            SegSocialTxt := w_txtEntero + w_txtDecimal;
                            QuitarBlancos(SegSocialTxt);
                            RellenarCeros(SegSocialTxt, 13);
                            RellenarBlancos(w_txtSignoEspecie, 1);
                            RellenarCeros(w_txtValoracion, 13);
                            w_txtEspecie := w_txtSignoEspecie + w_txtImpPercep3 + w_txtImpRet3 + w_txtImpRet3;
                            RellenarCeros(w_txtEjercicioDevengo, 4);
                            // Obtener valor de Ceuta o Melilla del proveedor (índice del Option)
                            if RProveedor.Get(Declara190Temp."Cod. proveedor") then begin
                                case RProveedor."IBA.IRPF.Ceuta o Melilla" of
                                    RProveedor."IBA.IRPF.Ceuta o Melilla"::" ":
                                        w_txtCeuta := '0';
                                    RProveedor."IBA.IRPF.Ceuta o Melilla"::"Ceuta y Melilla":
                                        w_txtCeuta := '1';
                                    RProveedor."IBA.IRPF.Ceuta o Melilla"::"La Palma":
                                        w_txtCeuta := '2';
                                end;
                            end
                            else
                                w_txtCeuta := '0';
                            CalculaDatosAdicionales;
                            if Declara190Temp."Cod. provincia" = '' then Declara190Temp."Cod. provincia" := '00';
                            w_txtTextoSalida := '2' + '190' + w_txtEjercicio + w_txtCIFNIF + w_txtNifPerceptor + w_txtNifRepre + w_txtNombre + Declara190Temp."Cod. provincia" + w_txtClave + Declara190Temp.Subclave + Declara190Temp.Signo + w_txtImpPercep2 + w_txtImpRet2 + w_txtEspecie + w_txtEjercicioDevengo + w_txtCeuta;
                            Clear(TextoSalida22);
                            locTextInability := CalculateInabilityData();
                            W_fileOutStream.WriteText(w_txtTextoSalida + w_txtDatosAdicionales + locTextInability + PadStr('', 73, '0') + PadStr('', 106, ' ') + CR + LF);
                        end;
                    until Declara190Temp.Next = 0;
                end;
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

    trigger OnPostReport()
    begin
        // FILE - w_fileArchSalida.CLOSE;
        // FILE - FileManagement.DownloadToFile(ServerTempFileName, w_txtArchExt);
        w_dlgVentana.Close();
        //EJBw_fileArchSalida.blob.CreateInStream(W_fileInStream); //IBA NPC Pasar a BC14
        //IBA NPC Pasar a BC14
        w_fileArchSalida.CreateInStream(W_fileInStream, TextEncoding::MSDos);

        GtextTofile := 'D190.ASC';
        DownloadFromStream(W_fileInStream, GtextDialogtitle, GtextTolder, GtextToFilter, GtextTofile)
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
        //EJBw_fileArchSalida.Blob.CreateOutStream(W_fileOutStream);
        //IBA NPC Pasar a BC14 
        w_fileArchSalida.CreateOutStream(W_fileOutStream, TextEncoding::MSDos);
        w_txtEjercicio := Format(w_intEjercicio);
        if StrLen(w_txtEjercicio) <> 4 then Error('Debe introducir los 4 dígitos en el ejercicio');
        RellenarCeros(w_txtCIFNIF, 9);
        w_txtRazonSocial := ConvertStr(w_txtRazonSocial, 'Ññ', 'Nn');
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
        w_txtNombrePersona := ConvertStr(w_txtNombrePersona, 'Ññ', 'Nn');
        RellenarBlancos(w_txtNombrePersona, 40);
        w_TtxtNumJustificante := Format(w_txtNumJustificante);
        if StrLen(w_TtxtNumJustificante) <> 13 then RellenarCeros(w_TtxtNumJustificante, 13);
        if w_blnComplementaria then
            w_txtDeclara := 'C'
        else
            w_txtDeclara := ' ';
        if w_blnSustitutiva then
            w_txtDeclara := w_txtDeclara + 'S'
        else
            w_txtDeclara := w_txtDeclara + ' ';
        if w_blnSustitutiva or w_blnComplementaria then begin
            w_TtxtNumJustAnt := Format(w_txtNumJustAnt);
            if StrLen(w_TtxtNumJustAnt) <> 13 then Error('El número de justificante debe tener longitud 13');
        end
        else
            RellenarCeros(w_TtxtNumJustAnt, 13);
        //Calculamos el número total de perceptores.
        w_recDecla.Reset;
        w_recDecla.CopyFilters("Declaración 111-190 IRPF");
        w_recDecla.SetRange(Ejercicio, w_intEjercicio);
        w_recDecla.SetFilter("Percepcion integra", '<>%1', 0);
        w_recDecla.SetCurrentKey("NIF Perceptor", Ejercicio, "Clave percepcion", Subclave, "Modo de percepcion M111-190");
        if w_recDecla.FindSet then
            repeat
                if not primeravez then begin
                    primeravez := true;
                    w_intNumPercep += 1;
                    AntCIF := w_recDecla."NIF Perceptor";
                    AntClave := w_recDecla."Clave percepcion";
                    AntSubClave := w_recDecla.Subclave;
                end
                else begin
                    if w_recDecla."NIF Perceptor" <> AntCIF then begin
                        w_intNumPercep += 1;
                        AntCIF := w_recDecla."NIF Perceptor";
                        AntClave := w_recDecla."Clave percepcion";
                        AntSubClave := w_recDecla.Subclave;
                    end
                    else if (w_recDecla."NIF Perceptor" = AntCIF) and (w_recDecla."Clave percepcion" <> AntClave) then begin
                        w_intNumPercep += 1;
                        AntClave := w_recDecla."Clave percepcion";
                        AntSubClave := w_recDecla.Subclave;
                    end
                    else if (w_recDecla."NIF Perceptor" = AntCIF) and (w_recDecla."Clave percepcion" = AntClave) and (w_recDecla.Subclave <> AntSubClave) then begin
                        w_intNumPercep += 1;
                        AntSubClave := w_recDecla.Subclave;
                    end;
                end;
            until w_recDecla.Next = 0;
        w_txtNumPercep := Format(w_intNumPercep);
        RellenarCeros(w_txtNumPercep, 9);
        //Importe total de percepciones dinerarias;
        if w_recDecla.FindFirst() then
            if "Declaración 111-190 IRPF".GetFilters = '' then begin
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
        //dinerarias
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
        w_txtTextoSalida := '1' + '190' + w_txtEjercicio + w_txtCIFNIF + w_txtRazonSocial + w_txtSoporte + w_txtTelPersona + w_txtNombrePersona + w_TtxtNumJustificante + w_txtDeclara + w_TtxtNumJustAnt + w_txtNumPercep + w_txtSigno + w_txtImpPercep + w_txtImpRet;
        W_fileOutStream.WriteText(w_txtTextoSalida + PadStr('', 312, ' ') + PadStr('', 13, '0') + CR + LF);
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_txtArchExt: Text;
        w_intEjercicio: Integer;
        w_txtRazonSocial: Text[40];
        w_optTipoSoporte: Option " ",Cinta,Disquete,"Telemática";
        w_txtNumJustificante: Text[13];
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
        w_txtBlanco: Text[250];
        w_txtTextoSalida: Text[250];
        TextoSalida22: Text[250];
        TextoSalida23: Text[1];
        w_txtEspecie: Text[40];
        w_txtEjercicioDevengo: Text[4];
        w_txtCeuta: Text[1];
        w_txtDatosAdicionales: Text[102];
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
        Blanco: Text[246];
        ServerTempFileName: Text[1024];
        FileManagement: Codeunit "File Management";
        Text10709: Label 'Path to export 340 file.';
        "// INC-2015-10-46478": Integer;
        Declara190: Record "IBA.IRPF.Declaracion 190";
        Declara190Temp: Record "IBA.IRPF.Declaracion 190" temporary;
        PIDinerarias: Decimal;
        RPDinerarias: Decimal;
        PIEspecie: Decimal;
        RPEspecie: Decimal;
        w_txtImpPercep3: Text[13];
        w_txtImpRet3: Text[13];
        w_DecImpPercepcionE: Decimal;
        w_DecImpRetenE: Decimal;
        w_txtSignoE: Text[1];
        w_txtImpPercep4: Text[13];
        w_txtImpRet4: Text[13];
        Recurso: Record Resource;
        primeravez: Boolean;
        AntCIF: Text[30];
        AntClave: Code[10];
        AntSubClave: Text[10];
        w_txtBlanco2: Text[250];
        SegSocial: Decimal;
        SegSocialTxt: Text[13];
        DatosAd190: Record "IBA.IRPF.Datos adic. M190";
        ComputoHijo1: Text[1];
        ComputoHijo2: Text[1];
        ComputoHijo3: Text[1];
        ComunicaPrestV: Text[1];
        GtextDialogtitle: Label 'Declaración 190';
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

    procedure CalculaDatosAdicionales()
    begin
        Clear(AñoNac);
        Clear(SituacionF);
        Clear(NifCony);
        Clear(Disca);
        Clear(Rela);
        Clear(Prolong);
        Clear(Movili);
        Clear(Reduc);
        Clear(GastosDeducibles);
        Clear(Pension);
        Clear(Anualidad);
        Clear(Menor3);
        Clear(Menor3PorEntero);
        Clear(Resto);
        Clear(RestoPorEntero);
        Clear("Disca>33<65");
        Clear("Disca>33<65Ent");
        Clear(DiscaMovRed);
        Clear(DiscaMovRedEnt);
        Clear("Disca>65");
        Clear("Disca>65Ent");
        Clear(AsceMen75);
        Clear(AsceMen75Ent);
        Clear(AsceMayorIgual75);
        Clear(AsceMayorIgual75Ent);
        Clear("Asce>33<65");
        Clear("Asce>33<65Ent");
        Clear(AsceMovRed);
        Clear(AsceMovRedEnt);
        Clear("Asce>65");
        Clear("Asce>65Ent");
        Clear(ComputoHijo1);
        Clear(ComputoHijo2);
        Clear(ComputoHijo3);
        Clear(ComunicaPrestV);
        GastosDeducibles := SegSocialTxt;
        //Nuevo.
        if Declara190Temp."Tipo movimiento" = Declara190Temp."Tipo movimiento"::Recurso then begin
            if DatosAd190.Get(DatosAd190.Tipo::Recurso, Declara190Temp."Cod. proveedor") then begin
                AñoNac := DatosAd190."Anio de nacimiento";
                RellenarCeros(AñoNac, 4);
                case DatosAd190."Situacion familiar" of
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
                NifCony := DatosAd190."Nif del conyuge";
                RellenarBlancos(NifCony, 9);
                case DatosAd190.Discapacidad of
                    0:
                        begin
                            //Disca := ' ';
                            Disca := '0';
                        end;
                    1:
                        begin
                            Disca := '0';
                        end;
                    2:
                        begin
                            Disca := '1';
                        end;
                    3:
                        begin
                            Disca := '2';
                        end;
                    4:
                        begin
                            Disca := '3';
                        end;
                end;
                case DatosAd190."Contrato o relacion" of
                    0:
                        begin
                            Rela := '0';
                        end;
                    1:
                        begin
                            Rela := '1';
                        end;
                    2:
                        begin
                            Rela := '2';
                        end;
                    3:
                        begin
                            Rela := '3';
                        end;
                    4:
                        begin
                            Rela := '4';
                        end;
                end;
                if DatosAd190."Mov geografica-aceptacion 2014" then
                    Prolong := 'X'
                else
                    Prolong := ' ';
                if DatosAd190."Movilidad geografica" then
                    Movili := '1'
                else
                    Movili := '0';
                w_txtDecimal := Format(DatosAd190."Reducciones aplicables", 3, '<Decimals>');
                if StrPos(w_txtDecimal, ',') = 1 then
                    w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                else if StrPos(w_txtDecimal, ',') = 2 then
                    w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                else
                    w_txtDecimal := '00';
                w_txtEntero := Format(DatosAd190."Reducciones aplicables", 11, '<Integer>');
                Reduc := w_txtEntero + w_txtDecimal;
                QuitarBlancos(Reduc);
                RellenarCeros(Reduc, 13);
                w_txtDecimal := Format(DatosAd190."Pensiones compensatorias", 3, '<Decimals>');
                if StrPos(w_txtDecimal, ',') = 1 then
                    w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                else if StrPos(w_txtDecimal, ',') = 2 then
                    w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                else
                    w_txtDecimal := '00';
                w_txtEntero := Format(DatosAd190."Pensiones compensatorias", 11, '<Integer>');
                Pension := w_txtEntero + w_txtDecimal;
                QuitarBlancos(Pension);
                RellenarCeros(Pension, 13);
                w_txtDecimal := Format(DatosAd190."Anualidades por alimentos", 3, '<Decimals>');
                if StrPos(w_txtDecimal, ',') = 1 then
                    w_txtDecimal := CopyStr(w_txtDecimal, 2, 2)
                else if StrPos(w_txtDecimal, ',') = 2 then
                    w_txtDecimal := CopyStr(w_txtDecimal, 3) + '0'
                else
                    w_txtDecimal := '00';
                w_txtEntero := Format(DatosAd190."Anualidades por alimentos", 11, '<Integer>');
                Anualidad := w_txtEntero + w_txtDecimal;
                QuitarBlancos(Anualidad);
                RellenarCeros(Anualidad, 13);
                Menor3 := DatosAd190."H.O.D. Menor 3 años total";
                RellenarCeros(Menor3, 1);
                Menor3PorEntero := DatosAd190."H.O.D. Menor 3 años por entero";
                RellenarCeros(Menor3PorEntero, 1);
                Resto := DatosAd190."H.O.D. Resto total";
                RellenarCeros(Resto, 2);
                RestoPorEntero := DatosAd190."H.O.D. Resto por entero";
                RellenarCeros(RestoPorEntero, 2);
                "Disca>33<65" := DatosAd190."H.O.D.D. >= 33% <65% total";
                RellenarCeros("Disca>33<65", 2);
                "Disca>33<65Ent" := DatosAd190."H.O.D.D. >= 33% <65% entero";
                RellenarCeros("Disca>33<65Ent", 2);
                DiscaMovRed := DatosAd190."H.O.D.D. mov. reducida total";
                RellenarCeros(DiscaMovRed, 2);
                DiscaMovRedEnt := DatosAd190."H.O.D.D. mov. reducida entero";
                RellenarCeros(DiscaMovRedEnt, 2);
                "Disca>65" := DatosAd190."H.O.D.D. >= 65% total";
                RellenarCeros("Disca>65", 2);
                "Disca>65Ent" := DatosAd190."H.O.D.D. >= 65% entero";
                RellenarCeros("Disca>65Ent", 2);
                AsceMen75 := DatosAd190."Ascendientes<75 años No. total";
                RellenarCeros(AsceMen75, 1);
                AsceMen75Ent := DatosAd190."Ascendientes <75 años Entero";
                RellenarCeros(AsceMen75Ent, 1);
                AsceMayorIgual75 := DatosAd190."Ascendientes >75 años Total";
                RellenarCeros(AsceMayorIgual75, 1);
                AsceMayorIgual75Ent := DatosAd190."Ascendientes >75 años Entero";
                RellenarCeros(AsceMayorIgual75Ent, 1);
                "Asce>33<65" := DatosAd190."A.D. >= 33 y < 65 Total";
                RellenarCeros("Asce>33<65", 1);
                "Asce>33<65Ent" := DatosAd190."A.D. >= 33 y > 65 Entero";
                RellenarCeros("Asce>33<65Ent", 1);
                AsceMovRed := DatosAd190."A.D. mov. reducida Nº Total";
                RellenarCeros(AsceMovRed, 1);
                AsceMovRedEnt := DatosAd190."A.D. mov. reducida Entero";
                RellenarCeros(AsceMovRedEnt, 1);
                "Asce>65" := DatosAd190."A.D. >=65 Total";
                RellenarCeros("Asce>65", 1);
                "Asce>65Ent" := DatosAd190."A.D. >= 65 Entero";
                RellenarCeros("Asce>65Ent", 1);
                case DatosAd190."Computo hijo 1" of
                    0:
                        begin
                            ComputoHijo1 := '0';
                        end;
                    1:
                        begin
                            ComputoHijo1 := '1';
                        end;
                    2:
                        begin
                            ComputoHijo1 := '2';
                        end;
                end;
                case DatosAd190."Computo hijo 2" of
                    0:
                        begin
                            ComputoHijo2 := '0';
                        end;
                    1:
                        begin
                            ComputoHijo2 := '1';
                        end;
                    2:
                        begin
                            ComputoHijo2 := '2';
                        end;
                end;
                case DatosAd190."Computo hijo 3" of
                    0:
                        begin
                            ComputoHijo3 := '0';
                        end;
                    1:
                        begin
                            ComputoHijo3 := '1';
                        end;
                    2:
                        begin
                            ComputoHijo3 := '2';
                        end;
                end;
                case DatosAd190."Comunica. prest. vivienda hab." of
                    0:
                        begin
                            ComunicaPrestV := '0';
                        end;
                    1:
                        begin
                            ComunicaPrestV := '1';
                        end;
                end;
            end
            else begin
                RellenarCeros(AñoNac, 4);
                RellenarCeros(SituacionF, 1);
                RellenarBlancos(NifCony, 9);
                RellenarCeros(Disca, 1);
                RellenarCeros(Rela, 1);
                RellenarCeros(Prolong, 1);
                RellenarCeros(Movili, 1);
                RellenarCeros(Reduc, 13);
                RellenarCeros(GastosDeducibles, 13);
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
                RellenarCeros(ComputoHijo1, 1);
                RellenarCeros(ComputoHijo2, 1);
                RellenarCeros(ComputoHijo3, 1);
                RellenarCeros(ComunicaPrestV, 1);
            end;
        end
        else begin
            RellenarCeros(AñoNac, 4);
            RellenarCeros(SituacionF, 1);
            RellenarBlancos(NifCony, 9);
            RellenarCeros(Disca, 1);
            RellenarCeros(Rela, 1);
            RellenarCeros(Prolong, 1);
            RellenarCeros(Movili, 1);
            RellenarCeros(Reduc, 13);
            RellenarCeros(GastosDeducibles, 13);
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
            RellenarCeros(ComputoHijo1, 1);
            RellenarCeros(ComputoHijo2, 1);
            RellenarCeros(ComputoHijo3, 1);
            RellenarCeros(ComunicaPrestV, 1);
        end;
        w_txtDatosAdicionales := AñoNac + SituacionF + NifCony + Disca + Rela + Prolong + Movili + Reduc + GastosDeducibles + Pension + Anualidad + Menor3 + Menor3PorEntero + Resto + RestoPorEntero + "Disca>33<65" + "Disca>33<65Ent" + DiscaMovRed + DiscaMovRedEnt + "Disca>65" + "Disca>65Ent" + AsceMen75 + AsceMen75Ent + AsceMayorIgual75 + AsceMayorIgual75Ent + "Asce>33<65" + "Asce>33<65Ent" + AsceMovRed + AsceMovRedEnt + "Asce>65" + "Asce>65Ent" + ComputoHijo1 + ComputoHijo2 + ComputoHijo3 + ComunicaPrestV;
    end;

    procedure CalculateInabilityData() r_Text: text[67]
    var
        locPerpDinIncapLaboral_Sign: Text[1];
        locPerpDinIncapLaboral_PerpIntegra: Text[13];
        locPerpDinIncapLaboral_Retencion: Text[13];
        locPerpEspecieIncapLaboral_Sign: Text[1];
        locPerpEspecieIncapLaboral_PerpIntegra: Text[13];
        locIngresoCuentaIncapLaboral: Text[13];
        locIngresoCuentaRepercutidoIncapLaboral: Text[13];
    begin
        clear(locPerpDinIncapLaboral_Sign);
        clear(locPerpDinIncapLaboral_PerpIntegra);
        clear(locPerpDinIncapLaboral_Retencion);
        clear(locPerpEspecieIncapLaboral_Sign);
        clear(locPerpEspecieIncapLaboral_PerpIntegra);
        clear(locIngresoCuentaIncapLaboral);
        clear(locIngresoCuentaRepercutidoIncapLaboral);
        locPerpDinIncapLaboral_Sign := ' ';
        RellenarCeros(locPerpDinIncapLaboral_PerpIntegra, 13);
        RellenarCeros(locPerpDinIncapLaboral_Retencion, 13);
        locPerpEspecieIncapLaboral_Sign := ' ';
        RellenarCeros(locPerpEspecieIncapLaboral_PerpIntegra, 13);
        RellenarCeros(locIngresoCuentaIncapLaboral, 13);
        RellenarCeros(locIngresoCuentaRepercutidoIncapLaboral, 13);
        r_Text := locPerpDinIncapLaboral_Sign + locPerpDinIncapLaboral_PerpIntegra + locPerpDinIncapLaboral_Retencion + locPerpEspecieIncapLaboral_Sign + locPerpEspecieIncapLaboral_PerpIntegra + locIngresoCuentaIncapLaboral + locIngresoCuentaRepercutidoIncapLaboral;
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
