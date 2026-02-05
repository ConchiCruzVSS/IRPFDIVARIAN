codeunit 70002 "IBA.IRPF.Reg. C/G-Mov. ret."
{
    TableNo = "G/L Register";

    trigger OnRun();
    begin
        w_recMovRet.SETRANGE(w_recMovRet."No. mov.", Rec."From Entry No.", Rec."To Entry No.");
        PAGE.RUN(PAGE::"IBA.IRPF.Movs. retencion", w_recMovRet);
    end;

    procedure CrearRetencion(LDiario: Record "Gen. Journal Line";
    GlReg: Record "G/L Entry")
    var
        InfoEmp: Record "Company Information";
        ConfConta: Record "General Ledger Setup";
        FacCompra: Record "Purch. Inv. Header";
        LinFacCompra: Record "Purch. Inv. Line";
        AboCompra: Record "Purch. Cr. Memo Hdr.";
        LinAboCompra: Record "Purch. Cr. Memo Line";
        NoMovRet: Integer;
        W_BASE: Decimal;
        W_RET: Decimal;
        W_FACT: Decimal;
        w_recProveedor: Record Vendor;
        w_txtCifNif: Text[20];
        w_decImporte: Decimal;
        Percep: Code[20];
    begin
        w_cdSubClavePer := '';
        //Evaluamos si la línea proviene de una factura o directamente de un diario.
        CASE LDiario."Document Type" OF
            LDiario."Document Type"::" ":
                BEGIN
                    //Tenemos que evaluar si la línea es de liquidación de la cuenta o si es una nómina.
                    ConfConta.GET;
                    InfoEmp.GET;
                    IF (LDiario."IBA.IRPF.Tipo perceptor" <> ConfConta."IBA.IRPF.Tipo perceptor liq") THEN BEGIN
                        NoMovRet := TraerNoMovRetencion;
                        w_decImporte := LDiario."IBA.IRPF.Base retencion";
                        //Corregimos el signo
                        IF LDiario.Amount > 0 THEN BEGIN
                            IF LDiario."IBA.IRPF.Base retencion" < 0 THEN LDiario."IBA.IRPF.Base retencion" := LDiario."IBA.IRPF.Base retencion" * (-1);
                        END
                        ELSE BEGIN //Negativo
                            IF LDiario."IBA.IRPF.Base retencion" > 0 THEN LDiario."IBA.IRPF.Base retencion" := LDiario."IBA.IRPF.Base retencion" * (-1);
                        END;
                        w_cdSubClavePer := LDiario."IBA.IRPF.Subclave percepcion";
                        w_decSS := LDiario."IBA.IRPF.Seguridad social";
                        IF LDiario."IBA.IRPF.Tipo ficha 111" = LDiario."IBA.IRPF.Tipo ficha 111"::Recurso THEN
                            Percep := LDiario."IBA.IRPF.Percepto"
                        ELSE
                            Percep := '';
                        CrearMovRetencion(NoMovRet, LDiario."IBA.IRPF.Percepto", LDiario.Description, '', LDiario."Document Date", LDiario."Posting Date", LDiario."Document No.", 0, LDiario."IBA.IRPF.Base retencion", ROUND((LDiario.Amount / LDiario."IBA.IRPF.Base retencion") * 100, 0.01), LDiario."IBA.IRPF.Tipo perceptor", LDiario."IBA.IRPF.Clave percepcion", LDiario.Amount, LDiario."Account No.", LDiario."IBA.IRPF.C.P.", LDiario."Source Code", LDiario."Currency Code", LDiario."IBA.IRPF.Modo perc. M111-180", LDiario."IBA.IRPF.Epigrafes modelo 111", Percep, '', LDiario, glreg);
                    END;
                END;
            //Factura
            LDiario."Document Type"::Invoice:
                BEGIN
                    //Traemos el documento.
                    IF FacCompra.GET(LDiario."Document No.") THEN BEGIN
                        FacCompra.CALCFIELDS("Amount Including VAT");
                        LinFacCompra.RESET;
                        LinFacCompra.SETRANGE("Document No.", FacCompra."No.");
                        LinFacCompra.SETRANGE("IBA.IRPF.Lin. retencion", TRUE);
                        IF LinFacCompra.FIND('-') THEN BEGIN
                            REPEAT
                                NoMovRet := TraerNoMovRetencion;
                                //W_BASE := LinFacCompra."Direct Unit Cost";//Sgp comentado original
                                W_BASE := getBaseAmount(LinFacCompra."Document No.", 1); //new
                                W_RET := LDiario.Amount;
                                W_FACT := FacCompra."Amount Including VAT";
                                IF W_FACT > 0 THEN BEGIN //Tiene que ir al Haber, es decir, signo negativo
                                    IF W_BASE > 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET > 0 THEN W_RET := (-1) * W_RET;
                                END
                                ELSE BEGIN //Tiene que ir al debe, es decir, signo positivo
                                    IF W_BASE < 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET < 0 THEN W_RET := (-1) * W_RET;
                                END;
                                w_cdSubClavePer := LinFacCompra."IBA.IRPF.Subclave percepcion";
                                w_decSS := LDiario."IBA.IRPF.Seguridad social";
                                CrearMovRetencion(NoMovRet, FacCompra."Pay-to Vendor No.", FacCompra."Pay-to Name", FacCompra."VAT Registration No.", FacCompra."Document Date", FacCompra."Posting Date", FacCompra."No.", W_FACT, W_BASE, LinFacCompra.Quantity * 100, LinFacCompra."IBA.IRPF.Tipo perceptor", LinFacCompra."IBA.IRPF.Clave percepcion", W_RET, LinFacCompra."No.", FacCompra."Pay-to Post Code", LDiario."Source Code", FacCompra."Currency Code", LinFacCompra."IBA.IRPF.Modo perc. M111-180", LinFacCompra."IBA.IRPF.Epigrafes modelo 111", '', LinFacCompra."IBA.IRPF.No inmueble M180", LDiario, GlReg);
                            UNTIL LinFacCompra.NEXT = 0;
                        END;
                    END;
                END;
            //Abono
            LDiario."Document Type"::"Credit Memo":
                BEGIN
                    //Traemos el documento.
                    IF AboCompra.GET(LDiario."Document No.") THEN BEGIN
                        AboCompra.CALCFIELDS("Amount Including VAT");
                        LinAboCompra.RESET;
                        LinAboCompra.SETRANGE("Document No.", AboCompra."No.");
                        LinAboCompra.SETRANGE("IBA.IRPF.Lin. retencion", TRUE);
                        IF LinAboCompra.FIND('-') THEN BEGIN
                            REPEAT
                                NoMovRet := TraerNoMovRetencion;
                                //W_BASE := LinAboCompra."Direct Unit Cost";//orignal
                                W_BASE := getBaseAmount(LinAboCompra."Document No.", 2); //sgp
                                W_RET := LDiario.Amount;
                                W_FACT := AboCompra."Amount Including VAT";
                                IF W_FACT > 0 THEN BEGIN //Tiene que ir al debe
                                    IF W_BASE < 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET < 0 THEN W_RET := (-1) * W_RET;
                                    W_FACT := -1 * W_FACT;
                                END
                                ELSE BEGIN
                                    IF W_BASE > 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET > 0 THEN W_RET := (-1) * W_RET;
                                    W_FACT := -1 * W_FACT;
                                END;
                                w_cdSubClavePer := LinAboCompra."IBA.IRPF.Subclave percepcion";
                                w_decSS := LDiario."IBA.IRPF.Seguridad social";
                                CrearMovRetencion(NoMovRet, AboCompra."Pay-to Vendor No.", AboCompra."Pay-to Name", AboCompra."VAT Registration No.", AboCompra."Document Date", AboCompra."Posting Date", AboCompra."No.", W_FACT, W_BASE, LinAboCompra.Quantity * 100, LinAboCompra."IBA.IRPF.Tipo perceptor", LinAboCompra."IBA.IRPF.Clave percepcion", W_RET, LinAboCompra."No.", AboCompra."Pay-to Post Code", LDiario."Source Code", AboCompra."Currency Code", LinAboCompra."IBA.IRPF.Modo perc. M111-180", LinAboCompra."IBA.IRPF.Epigrafes modelo 111", '', LinAboCompra."IBA.IRPF.No inmueble M180", LDiario, GlReg);
                            UNTIL LinAboCompra.NEXT = 0;
                        END;
                    END;
                END;
        END;
    end;

    procedure CrearMovRetencion(NoMov: Integer;
    NoProv: Code[20];
    Descrip: Text[50];
    CifNif: Text[20];
    FEmiDoc: Date;
    FReg: Date;
    NoDoc: Code[20];
    ImpFactura: Decimal;
    BaseRet: Decimal;
    "%Ret": Decimal;
    TipoPer: Code[10];
    ClavePer: Code[10];
    ImpRet: Decimal;
    CtaRet: Text[20];
    CP: Code[20];
    CodOrigen: Code[10];
    CodDivisa: Code[10];
    Modo: Option "",Dinerarias,Especie;
    Epigrafe: Option "","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
    Percept: Code[20];
    NoInmueble: Code[10];
    var GenJnlLine: record "Gen. Journal Line";
    var GlReg: Record "G/L Entry")
    var
        MovRet: Record "IBA.IRPF.Mov. retencion";
        RecMOv: Record "G/L Entry";
        w_recProveedor: Record Vendor;
        w_recTipoPer: Record "IBA.IRPF.Tipo de Perceptor";
        Recurso: Record Resource;
    begin
        IF TipoPer = '' THEN ERROR('Debe introducir el Tipo de percepción');
        IF BaseRet = 0 THEN ERROR('Debe introducir la base de la retención');
        IF ClavePer = '' THEN ERROR('Debe introducir la Clave de percepción');
        w_recTipoPer.RESET;
        IF (w_recTipoPer.GET(TipoPer)) AND (w_recTipoPer."Requiere subclave") THEN IF w_cdSubClavePer = '' THEN ERROR('Debe introducir la Subclave de percepción, al ser requerida por el tipo de perceptor %1.', TipoPer);
        //MovRet."No. mov." := glreg."Entry No.";
        MovRet."No. mov." := NoMov + 1; //CCRUZ 28/08/2025
        MovRet."No. proveedor" := NoProv;
        MovRet.Descripcion := Descrip;
        IF CifNif = '' THEN BEGIN
            IF Percept <> '' THEN BEGIN
                IF Recurso.GET(Percept) THEN CifNif := Recurso."IBA.IRPF.CIF NIF";
            END
            ELSE BEGIN
                CLEAR(w_recProveedor);
                IF w_recProveedor.GET(NoProv) THEN CifNif := w_recProveedor."VAT Registration No.";
            END;
        END;
        MovRet."CIF/NIF" := CifNif;
        MovRet."Fecha emision documento" := FEmiDoc;
        MovRet."Fecha registro" := FReg;
        MovRet."No. documento" := NoDoc;
        MovRet."Importe factura" := ImpFactura;
        MovRet."Base retencion" := BaseRet;
        MovRet."% retencion" := "%Ret";
        MovRet."Tipo de Perceptor" := TipoPer;
        MovRet."Clave de Percepcion" := ClavePer;
        MovRet."Subclave percepcion" := w_cdSubClavePer;
        MovRet."Seguridad social" := w_decSS;
        MovRet."Cta. retencion" := CtaRet;
        MovRet."C.P." := CP;
        MovRet."Cod. divisa" := CodDivisa;
        MovRet."No. asiento" := glreg."Transaction No.";
        MovRet."Cod. origen" := CodOrigen;
        w_recConfConta.GET;
        IF ((w_recProveedor.GET(NoProv)) AND (w_recProveedor."IBA.IRPF.No residente")) OR ((Recurso.GET(Percept)) AND (Recurso."IBA.IRPF.No residente")) THEN MovRet."No residente" := TRUE;
        IF CodOrigen <> 'DIAGEN' THEN BEGIN
            IF MovRet."Cod. divisa" <> '' THEN
                MovRet."Importe retencion" := CurrExchRate.ExchangeAmtLCYToFCY(WORKDATE, MovRet."Cod. divisa", ImpRet, CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"))
            ELSE
                MovRet."Importe retencion" := ImpRet;
            MovRet."Importe retencion (DL)" := ImpRet;
        END
        ELSE IF MovRet."Cod. divisa" <> '' THEN BEGIN
            MovRet."Importe retencion" := ImpRet;
            MovRet."Importe retencion (DL)" := CurrExchRate.ExchangeAmtFCYToLCY(WORKDATE, MovRet."Cod. divisa", ImpRet, CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"));
        END
        ELSE BEGIN
            MovRet."Importe retencion" := ImpRet;
            MovRet."Importe retencion (DL)" := ImpRet;
        END;
        IF RegDivisa.GET(CodDivisa) THEN MovRet."Importe retencion" := ROUND(MovRet."Importe retencion", RegDivisa."Amount Rounding Precision");
        MovRet."Importe retencion (DL)" := ROUND(MovRet."Importe retencion (DL)", w_recConfConta."Amount Rounding Precision");
        IF MovRet."Cod. divisa" <> '' THEN
            MovRet."Base retencion (DL)" := CurrExchRate.ExchangeAmtFCYToLCY(WORKDATE, MovRet."Cod. divisa", MovRet."Base retencion", CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"))
        ELSE
            MovRet."Base retencion (DL)" := MovRet."Base retencion";
        MovRet."Base retencion (DL)" := ROUND(MovRet."Base retencion (DL)", w_recConfConta."Amount Rounding Precision");
        IF MovRet."Cod. divisa" <> '' THEN
            MovRet."Importe Factura (DL)" := CurrExchRate.ExchangeAmtFCYToLCY(WORKDATE, MovRet."Cod. divisa", MovRet."Importe factura", CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"))
        ELSE
            MovRet."Importe Factura (DL)" := MovRet."Importe factura";
        MovRet."Importe Factura (DL)" := ROUND(MovRet."Importe Factura (DL)", w_recConfConta."Amount Rounding Precision");
        MovRet."Cod. recurso" := Percept;
        IF Percept <> '' THEN MovRet."Tipo movimiento" := MovRet."Tipo movimiento"::Recurso;
        MovRet."Epigrafes modelo 111" := Epigrafe;
        MovRet."Modo de percepcion M111-180" := Modo;
        MovRet."No. inmueble proveedor" := NoInmueble;
        MovRet.INSERT;
    end;

    procedure TraerNoMovRetencion(): Integer
    var
        MovRet: Record "IBA.IRPF.Mov. retencion";
    begin
        IF MovRet.FINDLAST THEN
            EXIT(MovRet."No. mov.")
        ELSE
            EXIT(0);
    end;

    procedure "IBA.IRPF.CompruebaDatos"(LinDiario: Record "Gen. Journal Line";
    var GlReg: Record "G/L Register")
    var
        Claves: Record "IBA.IRPF.Claves de Percepcion";
        Prov: Record Vendor;
        SubClaves: Record "IBA.IRPF.Subclaves Percepcion";
        RLinDiario: Record "Gen. Journal Line";
    begin
        // I - CompruebaM111
        CLEAR(LinDiario);
        RLinDiario.SETRANGE("Journal Template Name", LinDiario."Journal Template Name");
        RLinDiario.SETRANGE("Journal Batch Name", LinDiario."Journal Batch Name");
        RLinDiario.SETRANGE("IBA.IRPF.Lin. retencion", TRUE);
        IF RLinDiario.FINDSET THEN
            REPEAT
                IF (LinDiario."IBA.IRPF.Epigrafes modelo 111" <> LinDiario."IBA.IRPF.Epigrafes modelo 111"::" ") AND (LinDiario."IBA.IRPF.Modo perc. M111-180" = LinDiario."IBA.IRPF.Modo perc. M111-180"::" ") THEN ERROR('En modelo 111 es obligatorio indicar tipo de percepción dinerario o especie. Proceda a su introducción en línea %1', LinDiario."Line No.");
            UNTIL LinDiario.NEXT = 0;
        // F - CompruebaM111
        CLEAR(Claves);
        //Claves.SETRANGE( "Tipo de Perceptor", LinDiario."IBA.IRPF.Tipo perceptor" );
        Claves.SETRANGE("Codigo", LinDiario."IBA.IRPF.Clave percepcion");
        IF Claves.FINDFIRST THEN BEGIN
            IF Claves."Obliga. tipo Dineraria/Especie" THEN IF LinDiario."IBA.IRPF.Modo perc. M111-180" = LinDiario."IBA.IRPF.Modo perc. M111-180"::" " THEN ERROR('Según la Clave aplicada, es obligatorio completar Modo de percepción M111');
            IF (Claves."Epigrafes modelo 111" <> Claves."Epigrafes modelo 111"::" ") AND (LinDiario."IBA.IRPF.Epigrafes modelo 111" = LinDiario."IBA.IRPF.Epigrafes modelo 111"::" ") THEN ERROR('La clave de percepción tiene indicado un Epígrafe en el modelo 11, por favor, indíquelo en la línea de retención');
            CLEAR(SubClaves);
            //IF SubClaves.GET(LinDiario."IBA.IRPF.Tipo perceptor" , LinDiario."IBA.IRPF.Clave percepcion", LinDiario."IBA.IRPF.Subclave percepcion") THEN;
            IF SubClaves.GET(LinDiario."IBA.IRPF.Clave percepcion", LinDiario."IBA.IRPF.Subclave percepcion") THEN;
            IF ((Claves."Obliga. rellenar Seg. Social") OR (SubClaves."Obliga. rellenar Seg. Social")) AND (LinDiario."IBA.IRPF.Seguridad social" = 0) THEN ERROR('Es obligatorio indicar Gastos deducibles para recurso Nº %1', LinDiario."IBA.IRPF.Percepto");
            CLEAR(SubClaves);
            //IF SubClaves.GET(LinDiario."IBA.IRPF.Tipo perceptor" , LinDiario."IBA.IRPF.Clave percepcion", LinDiario."IBA.IRPF.Subclave percepcion") THEN;
            IF SubClaves.GET(LinDiario."IBA.IRPF.Clave percepcion", LinDiario."IBA.IRPF.Subclave percepcion") THEN;
            IF ((NOT Claves."Obliga. rellenar Seg. Social") AND (NOT SubClaves."Obliga. rellenar Seg. Social")) AND (LinDiario."IBA.IRPF.Seguridad social" <> 0) THEN ERROR('No es obligatorio indicar Gastos deducibles para recurso Nº %1', LinDiario."IBA.IRPF.Percepto");
        END;
    end;

    procedure CrearRetencionVenta(LDiario: Record "Gen. Journal Line";
    Glreg: Record "G/L Entry")
    var
        InfoEmp: Record "Company Information";
        ConfConta: Record "General Ledger Setup";
        FacVenta: Record "Sales Invoice Header";
        LinFacVenta: Record "Sales Invoice Line";
        AboVenta: Record "Sales Cr.Memo Header";
        LinAboVenta: Record "Sales Cr.Memo Line";
        NoMovRet: Integer;
        W_BASE: Decimal;
        W_RET: Decimal;
        W_FACT: Decimal;
        w_recProveedor: Record Vendor;
        w_txtCifNif: Text[20];
        w_decImporte: Decimal;
        Percep: Code[20];
    begin
        w_cdSubClavePer := '';
        //Evaluamos si la línea proviene de una factura o directamente de un diario.
        CASE LDiario."Document Type" OF //Diario.
            LDiario."Document Type"::" ":
                BEGIN
                    //Tenemos que evaluar si la línea es de liquidación de la cuenta o si es una nómina.
                    ConfConta.GET;
                    InfoEmp.GET;
                    IF (LDiario."IBA.IRPF.Tipo perceptor" <> ConfConta."IBA.IRPF.Tipo perceptor liq") THEN BEGIN
                        NoMovRet := TraerNoMovRetencion;
                        w_decImporte := LDiario."IBA.IRPF.Base retencion";
                        //Corregimos el signo
                        IF LDiario.Amount > 0 THEN BEGIN
                            IF LDiario."IBA.IRPF.Base retencion" < 0 THEN LDiario."IBA.IRPF.Base retencion" := LDiario."IBA.IRPF.Base retencion" * (-1);
                        END
                        ELSE BEGIN //Negativo
                            IF LDiario."IBA.IRPF.Base retencion" > 0 THEN LDiario."IBA.IRPF.Base retencion" := LDiario."IBA.IRPF.Base retencion" * (-1);
                        END;
                        w_cdSubClavePer := LDiario."IBA.IRPF.Subclave percepcion";
                        w_decSS := LDiario."IBA.IRPF.Seguridad social";
                        IF LDiario."IBA.IRPF.Tipo ficha 111" = LDiario."IBA.IRPF.Tipo ficha 111"::Recurso THEN
                            Percep := LDiario."IBA.IRPF.Percepto"
                        ELSE
                            Percep := '';
                        CrearMovRetencionVenta(NoMovRet, LDiario."IBA.IRPF.Percepto", LDiario.Description, '', LDiario."Document Date", LDiario."Posting Date", LDiario."Document No.", 0, LDiario."IBA.IRPF.Base retencion", ROUND((LDiario.Amount / LDiario."IBA.IRPF.Base retencion") * 100, 0.01), LDiario."IBA.IRPF.Tipo perceptor", LDiario."IBA.IRPF.Clave percepcion", LDiario.Amount, LDiario."Account No.", LDiario."IBA.IRPF.C.P.", LDiario."Source Code", LDiario."Currency Code", LDiario."IBA.IRPF.Modo perc. M111-180", LDiario."IBA.IRPF.Epigrafes modelo 111", Percep, '', Glreg);
                    END;
                END;
            //Factura
            LDiario."Document Type"::Invoice:
                BEGIN
                    //Traemos el documento.
                    IF FacVenta.GET(LDiario."Document No.") THEN BEGIN
                        FacVenta.CALCFIELDS("Amount Including VAT");
                        LinFacVenta.RESET;
                        LinFacVenta.SETRANGE("Document No.", FacVenta."No.");
                        LinFacVenta.SETRANGE("IBA.IRPF.Lin. retencion", TRUE);
                        IF LinFacVenta.FIND('-') THEN BEGIN
                            REPEAT
                                NoMovRet := TraerNoMovRetencion;
                                //W_BASE := LinFacVenta."Unit Price"; //original
                                W_BASE := getBaseAmount(LinFacVenta."Document No.", 3); //sgp
                                W_RET := LDiario.Amount;
                                W_FACT := FacVenta."Amount Including VAT";
                                IF W_FACT > 0 THEN BEGIN //Tiene que ir al Haber, es decir, signo negativo
                                    IF W_BASE > 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET > 0 THEN W_RET := (-1) * W_RET;
                                END
                                ELSE BEGIN //Tiene que ir al debe, es decir, signo positivo
                                    IF W_BASE < 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET < 0 THEN W_RET := (-1) * W_RET;
                                END;
                                w_cdSubClavePer := LinFacVenta."IBA.IRPF.Subclave percepcion";
                                w_decSS := LDiario."IBA.IRPF.Seguridad social";
                                CrearMovRetencionVenta(NoMovRet, FacVenta."Bill-to Customer No.", FacVenta."Bill-to Name", FacVenta."VAT Registration No.", FacVenta."Document Date", FacVenta."Posting Date", FacVenta."No.", W_FACT, W_BASE, LinFacVenta.Quantity * 100, LinFacVenta."IBA.IRPF.Tipo perceptor", LinFacVenta."IBA.IRPF.Clave percepcion", W_RET, LinFacVenta."No.", FacVenta."Bill-to Post Code", LDiario."Source Code", FacVenta."Currency Code", LinFacVenta."IBA.IRPF.Modo perc. M111-180", LinFacVenta."IBA.IRPF.Epígrafes modelo 111", '', '', Glreg);
                            UNTIL LinFacVenta.NEXT = 0;
                        END;
                    END;
                END;
            //Abono
            LDiario."Document Type"::"Credit Memo":
                BEGIN
                    //Traemos el documento.
                    IF AboVenta.GET(LDiario."Document No.") THEN BEGIN
                        AboVenta.CALCFIELDS("Amount Including VAT");
                        LinAboVenta.RESET;
                        LinAboVenta.SETRANGE("Document No.", AboVenta."No.");
                        LinAboVenta.SETRANGE("IBA.IRPF.Lin. retencion", TRUE);
                        IF LinAboVenta.FIND('-') THEN BEGIN
                            REPEAT
                                NoMovRet := TraerNoMovRetencion;
                                //W_BASE := LinAboVenta."Unit Price";//original
                                W_BASE := getBaseAmount(LinAboVenta."Document No.", 4);
                                W_RET := LDiario.Amount;
                                W_FACT := AboVenta."Amount Including VAT";
                                IF W_FACT > 0 THEN BEGIN //Tiene que ir al debe
                                    IF W_BASE < 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET < 0 THEN W_RET := (-1) * W_RET;
                                    W_FACT := -1 * W_FACT;
                                END
                                ELSE BEGIN
                                    IF W_BASE > 0 THEN W_BASE := -1 * W_BASE;
                                    IF W_RET > 0 THEN W_RET := (-1) * W_RET;
                                    W_FACT := -1 * W_FACT;
                                END;
                                w_cdSubClavePer := LinAboVenta."IBA.IRPF.Subclave percepcion";
                                w_decSS := LDiario."IBA.IRPF.Seguridad social";
                                CrearMovRetencionVenta(NoMovRet, AboVenta."Bill-to Customer No.", AboVenta."Bill-to Name", AboVenta."VAT Registration No.", AboVenta."Document Date", AboVenta."Posting Date", AboVenta."No.", W_FACT, W_BASE, LinAboVenta.Quantity * 100, LinAboVenta."IBA.IRPF.Tipo perceptor", LinAboVenta."IBA.IRPF.Clave percepcion", W_RET, LinAboVenta."No.", AboVenta."Bill-to Post Code", LDiario."Source Code", AboVenta."Currency Code", LinAboVenta."IBA.IRPF.Modo perc. M111-180", LinAboVenta."IBA.IRPF.Epigrafes modelo 111", '', '', Glreg);
                            UNTIL LinAboVenta.NEXT = 0;
                        END;
                    END;
                END;
        END;
    end;

    procedure CrearMovRetencionVenta(NoMov: Integer;
    NoProv: Code[20];
    Descrip: Text[50];
    CifNif: Text[20];
    FEmiDoc: Date;
    FReg: Date;
    NoDoc: Code[20];
    ImpFactura: Decimal;
    BaseRet: Decimal;
    "%Ret": Decimal;
    TipoPer: Code[10];
    ClavePer: Code[10];
    ImpRet: Decimal;
    CtaRet: Text[20];
    CP: Code[20];
    CodOrigen: Code[10];
    CodDivisa: Code[10];
    Modo111: Option "",Dinerarias,Especie;
    Epigrafe111: Option "","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
    Percept: Code[20];
    NoInmueble: Code[10];
    Glreg: Record "G/L Entry")
    var
        MovRet: Record "IBA.IRPF.Mov. retencion venta";
        RecMOv: Record "G/L Entry";
        w_recCliente: Record Customer;
        w_recTipoPer: Record "IBA.IRPF.Tipo de Perceptor";
        Recurso: Record Resource;
    begin
        IF TipoPer = '' THEN ERROR('Debe introducir el Tipo de percepción');
        IF BaseRet = 0 THEN ERROR('Debe introducir la base de la retención');
        IF ClavePer = '' THEN ERROR('Debe introducir la Clave de percepción');
        w_recTipoPer.RESET;
        IF (w_recTipoPer.GET(TipoPer)) AND (w_recTipoPer."Requiere subclave") THEN IF w_cdSubClavePer = '' THEN ERROR('Debe introducir la Subclave de percepción, al ser requerida por el tipo de perceptor %1.', TipoPer);
        MovRet."No. mov." := Glreg."Entry No.";
        MovRet."No. cliente" := NoProv;
        MovRet.Descripcion := Descrip;
        IF CifNif = '' THEN BEGIN
            IF Percept <> '' THEN BEGIN
                IF Recurso.GET(Percept) THEN CifNif := Recurso."IBA.IRPF.CIF NIF";
            END
            ELSE BEGIN
                CLEAR(w_recCliente);
                IF w_recCliente.GET(NoProv) THEN CifNif := w_recCliente."VAT Registration No.";
            END;
        END;
        MovRet."CIF/NIF" := CifNif;
        MovRet."Fecha emision documento" := FEmiDoc;
        MovRet."Fecha registro" := FReg;
        MovRet."No. documento" := NoDoc;
        MovRet."Importe factura" := ImpFactura;
        MovRet."Base retencion" := BaseRet;
        MovRet."% retencion" := "%Ret";
        MovRet."Tipo de Perceptor" := TipoPer;
        MovRet."Clave de Percepcion" := ClavePer;
        MovRet."Subclave percepcion" := w_cdSubClavePer;
        MovRet."Seguridad social" := w_decSS;
        MovRet."Cta. retencion" := CtaRet;
        MovRet."C.P." := CP;
        MovRet."Cod. divisa" := CodDivisa;
        MovRet."No. asiento" := Glreg."Transaction No.";
        MovRet."Cod. origen" := CodOrigen;
        w_recConfConta.GET;
        //  IF (w_recCliente.GET(NoProv)) AND (w_recCliente."No residente") THEN
        //     "No residente" := TRUE;
        IF CodOrigen <> 'DIAGEN' THEN BEGIN
            IF MovRet."Cod. divisa" <> '' THEN
                MovRet."Importe retencion" := CurrExchRate.ExchangeAmtLCYToFCY(WORKDATE, MovRet."Cod. divisa", ImpRet, CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"))
            ELSE
                MovRet."Importe retencion" := ImpRet;
            MovRet."Importe retencion (DL)" := ImpRet;
        END
        ELSE IF MovRet."Cod. divisa" <> '' THEN BEGIN
            MovRet."Importe retencion" := ImpRet;
            MovRet."Importe retencion (DL)" := CurrExchRate.ExchangeAmtFCYToLCY(WORKDATE, MovRet."Cod. divisa", ImpRet, CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"));
        END
        ELSE BEGIN
            MovRet."Importe retencion" := ImpRet;
            MovRet."Importe retencion (DL)" := ImpRet;
        END;
        IF RegDivisa.GET(CodDivisa) THEN MovRet."Importe retencion" := ROUND(MovRet."Importe retencion", RegDivisa."Amount Rounding Precision");
        MovRet."Importe retencion (DL)" := ROUND(MovRet."Importe retencion (DL)", w_recConfConta."Amount Rounding Precision");
        IF MovRet."Cod. divisa" <> '' THEN
            MovRet."Base retencion (DL)" := CurrExchRate.ExchangeAmtFCYToLCY(WORKDATE, MovRet."Cod. divisa", MovRet."Base retencion", CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"))
        ELSE
            MovRet."Base retencion (DL)" := MovRet."Base retencion";
        MovRet."Base retencion (DL)" := ROUND(MovRet."Base retencion (DL)", w_recConfConta."Amount Rounding Precision");
        IF MovRet."Cod. divisa" <> '' THEN
            MovRet."Importe Factura (DL)" := CurrExchRate.ExchangeAmtFCYToLCY(WORKDATE, MovRet."Cod. divisa", MovRet."Importe factura", CurrExchRate.ExchangeRate(WORKDATE, MovRet."Cod. divisa"))
        ELSE
            MovRet."Importe Factura (DL)" := MovRet."Importe factura";
        MovRet."Importe Factura (DL)" := ROUND(MovRet."Importe Factura (DL)", w_recConfConta."Amount Rounding Precision");
        MovRet."Cod. recurso" := Percept;
        //  IF Percept <> '' THEN
        //    MovRet."Tipo movimiento" := MovRet."Tipo movimiento"::Recurso;
        //  MovRet."Epigrafes modelo 111" := Epigrafe111;
        MovRet."Modo de percepcion M111-180" := Modo111;
        //  MovRet."No. inmueble proveedor" := NoInmueble;
        MovRet.INSERT;
    end;

    procedure TraerNoMovRetencionVenta(): Integer
    var
        Movret: Record "IBA.IRPF.Mov. retencion venta";
    begin
        IF MovRet.FINDLAST THEN
            EXIT(MovRet."No. mov.")
        ELSE
            EXIT(0);
    end;

    procedure "IBA.IRPF.CompruebaM111"(CabCom: Record "Purchase Header")
    var
        LinCompra: Record "Purchase Line";
        Claves: Record "IBA.IRPF.Claves de Percepcion";
    begin
        CLEAR(LinCompra);
        LinCompra.SETRANGE(LinCompra."Document Type", CabCom."Document Type");
        LinCompra.SETRANGE(LinCompra."Document No.", CabCom."No.");
        LinCompra.SETRANGE(LinCompra."IBA.IRPF.Lin. retencion", TRUE);
        IF LinCompra.FINDSET THEN
            REPEAT
                CLEAR(Claves);
                Claves.SETRANGE("Tipo de Perceptor", LinCompra."IBA.IRPF.Tipo perceptor");
                Claves.SETRANGE(Codigo, LinCompra."IBA.IRPF.Clave percepcion");
                Claves.SETRANGE("Cod. pais/region", CabCom."Buy-from Country/Region Code");
                IF Claves.FINDFIRST THEN BEGIN
                    IF Claves."Obliga. tipo Dineraria/Especie" THEN IF LinCompra."IBA.IRPF.Modo perc. M111-180" = LinCompra."IBA.IRPF.Modo perc. M111-180"::" " THEN ERROR('Según la Clave aplicada, es obligatorio completar Modo de percepción');
                    IF Claves."N inmueble ob. fra. Com. M180" THEN IF LinCompra."IBA.IRPF.No inmueble proveedor" = '' THEN ERROR('Según la Clave aplicada, es obligatorio completar Nº inmueble');
                    IF (Claves."Epigrafes modelo 111" <> Claves."Epigrafes modelo 111"::" ") AND (LinCompra."IBA.IRPF.Epigrafes modelo 111" = LinCompra."IBA.IRPF.Epigrafes modelo 111"::" ") THEN ERROR('La clave de percepción tiene indicado un Epígrafe en el modelo, por favor, indíquelo  en la línea de retención');
                END;
            UNTIL LinCompra.NEXT = 0;
    end;

    procedure getBaseAmount(p_DocNo: code[20];
    p_DocType: integer) r_BaseAmount: Decimal;
    var
        locPurchInvLine: record "Purch. Inv. Line";
        locPurchCrMemoLine: record "Purch. Cr. Memo Line";
        locSalesInvLine: record "Sales Invoice Line";
        locSalesCrMemoLine: record "Sales Cr.Memo Line";
    begin
        case p_DocType of
            1: //Purchase Invoice
                begin
                    locPurchInvLine.Reset();
                    locPurchInvLine.SetRange("Document No.", p_DocNo);
                    locPurchInvLine.SetRange("IBA.IRPF.Sujeto", true);
                    locPurchInvLine.SetRange("IBA.IRPF.Lin. retencion", false);
                    locPurchInvLine.CalcSums(Amount);
                    r_BaseAmount := locPurchInvLine.Amount;
                end;
            2: //Purchase Cr. Memo
                begin
                    locPurchCrMemoLine.Reset();
                    locPurchCrMemoLine.SetRange("Document No.", p_DocNo);
                    locPurchCrMemoLine.SetRange("IBA.IRPF.Sujeto", true);
                    locPurchCrMemoLine.SetRange("IBA.IRPF.Lin. retencion", false);
                    locPurchCrMemoLine.CalcSums(Amount);
                    r_BaseAmount := locPurchCrMemoLine.Amount;
                end;
            3: //Sales Invoice
                begin
                    locSalesInvLine.Reset();
                    locSalesInvLine.SetRange("Document No.", p_DocNo);
                    locSalesInvLine.SetRange("IBA.IRPF.Sujeto", true);
                    locSalesInvLine.SetRange("IBA.IRPF.Lin. retencion", false);
                    locSalesInvLine.CalcSums(Amount);
                    r_BaseAmount := locSalesInvLine.Amount;
                end;
            4: //Sales Cr. Memo
                begin
                    locSalesCrMemoLine.Reset();
                    locSalesCrMemoLine.SetRange("Document No.", p_DocNo);
                    locSalesCrMemoLine.SetRange("IBA.IRPF.Sujeto", true);
                    locSalesCrMemoLine.SetRange("IBA.IRPF.Lin. retencion", false);
                    locSalesCrMemoLine.CalcSums(Amount);
                    r_BaseAmount := locSalesCrMemoLine.Amount;
                end;
        end;
    end;

    var
        w_recMovRet: Record "IBA.IRPF.Mov. retencion";
        w_cdSubClavePer: Code[10];
        w_decSS: Decimal;
        w_recConfConta: Record "General Ledger Setup";
        RegDivisa: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
}
