tableextension 70010 "IBA.IRPF.Purchase Line" extends "Purchase Line"
{
    fields
    {
        field(70000; "IBA.IRPF.Tipo perceptor"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Tipo perceptor';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Tipo de Perceptor"."Codigo";
        }
        field(70001; "IBA.IRPF.Clave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Clave percepción';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Claves de Percepcion"."Codigo" WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo perceptor"));

            trigger OnValidate();
            begin
                "IBA.IRPF.GetPurchHeader_ext";
                PurchHeader_ext.TESTFIELD("IBA.IRPF.Tipo perceptor");
                if "IBA.IRPF.Clave percepcion" <> '' then begin
                    ClaveRet.RESET;
                    ClaveRet.SETRANGE("Tipo de Perceptor", PurchHeader_ext."IBA.IRPF.Tipo perceptor");
                    ClaveRet.SETRANGE(Codigo, PurchHeader_ext."IBA.IRPF.Clave percepcion");
                    ClaveRet.SETRANGE("Cod. pais/region", PurchHeader_ext."Pay-to Country/Region Code");
                    if not (PurchHeader_ext."Due Date" < PurchHeader_ext."IBA.IRPF.Fecha valid. Cer no r") then
                        ClaveRet.SETRANGE("Certificado N.R. en vigor", false)
                    else
                        ClaveRet.SETRANGE("Certificado N.R. en vigor", true);
                    if ClaveRet.FINDFIRST then begin
                        if ClaveRet."Cta. retencion" <> "No." then ERROR(TxtIBER001, ClaveRet."Cta. retencion");
                        VALIDATE(Quantity, ClaveRet."% Retencion" / 100);
                    end;
                end;
                if ("IBA.IRPF.Clave percepcion" = '') or ("IBA.IRPF.Clave percepcion" <> xRec."IBA.IRPF.Clave percepcion") then "IBA.IRPF.Subclave percepcion" := '';
            end;
        }
        field(70002; "IBA.IRPF.Lin. retencion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Lín. retencion';
            Description = 'IRPF';
        }
        field(70003; "IBA.IRPF.Sujeto"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sujeto IRPF';
            Description = 'IRPF';
        }
        field(70004; "IBA.IRPF.Subclave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Subclave percepción';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo perceptor"), "Clave percepcion" = FIELD("IBA.IRPF.Clave percepcion"));

            trigger OnValidate();
            begin
                if ("IBA.IRPF.Clave percepcion" = '') and ("IBA.IRPF.Subclave percepcion" <> '') then begin
                    MESSAGE(TxtIBER002);
                    "IBA.IRPF.Subclave percepcion" := '';
                end;
                if "IBA.IRPF.Subclave percepcion" <> '' then if SubClaveRet.GET("IBA.IRPF.Subclave percepcion", "IBA.IRPF.Clave percepcion") then if SubClaveRet."% Retencion" <> 0 then VALIDATE(Quantity, SubClaveRet."% Retencion" / 100)
            end;
        }
        field(70005; "IBA.IRPF.Epigrafes modelo 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Epígrafes modelo 111';
            Description = 'IRPF';
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70006; "IBA.IRPF.Modo perc. M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70007; "IBA.IRPF.No inmueble proveedor"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Nº inmueble proveedor';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Inmuebles proveedores"."No. inmueble" WHERE("Cod. proveedor" = FIELD("Buy-from Vendor No."), "Alquiler vigente" = CONST(true));

            trigger OnValidate();
            begin
                if "IBA.IRPF.No inmueble proveedor" <> '' then if InmProv.GET("IBA.IRPF.No inmueble proveedor", "Buy-from Vendor No.") then if not InmProv."Alquiler vigente" then ERROR('El inmueble nº %1 no tiene el alquiler vigente', "IBA.IRPF.No inmueble proveedor");
            end;
        }
    }
    /*trigger OnAfterInsert()
      begin
          //Rec."IBA.IRPF.GetPurchHeader_ext"();
          if PurchHeader_ext.get(Rec."Document Type", Rec."Document No.") then begin
              IF (PurchHeader_ext."IBA.IRPF.Tipo perceptor" <> '') AND (PurchHeader_ext."IBA.IRPF.Clave percepcion" <> '') THEN begin
                  if Rec.Type <> Rec.Type::" " then begin
                      Rec."IBA.IRPF.Sujeto" := TRUE;
                      IF Rec.Modify(true) THEN;
                  end;
              end;
          end;
      end;*/
    procedure "IBA.IRPF.GetPurchHeader_ext"();
    var
        DocNo: Code[20];
        DocType: Option;
    begin
        /*
            // ATP - Quito mensaje
            //Message('inicio');
            Rec.TestField("Document No.");
            // ATP - Quito mensaje
            //Message(DocNo, DocType);
            IF ("Document Type" <> PurchHeader_ext."Document Type") OR ("Document No." <> PurchHeader_ext."No.") THEN BEGIN
                DocNo := "Document No.";
                DocType := "Document Type";
                // ATP - Quito mensaje
                // Message(DocNo, DocType);
                PurchHeader_ext.GET(DocType, DocNo);
                IF PurchHeader_ext."Currency Code" = '' THEN
                    Currency_ext.InitRoundingPrecision
                ELSE BEGIN
                    PurchHeader_ext.TESTFIELD("Currency Factor");
                    Currency_ext.GET(PurchHeader_ext."Currency Code");
                    Currency_ext.TESTFIELD("Amount Rounding Precision");
                END;
            END;
            */
        PurchHeader_ext.GET("Document Type", "Document No.");
        IF PurchHeader_ext."Currency Code" = '' THEN
            Currency_ext.InitRoundingPrecision
        ELSE BEGIN
            PurchHeader_ext.TESTFIELD("Currency Factor");
            Currency_ext.GET(PurchHeader_ext."Currency Code");
            Currency_ext.TESTFIELD("Amount Rounding Precision");
        END;
    end;

    local procedure CopyFromGLAccount_ext()
    begin
        if PurchHeader_ext.get("Document Type", "Document No.") then;
        GLAcc_ext.GET("No.");
        GLAcc_ext.CheckGLAcc;
        IF NOT "System-Created Entry" THEN GLAcc_ext.TESTFIELD("Direct Posting", TRUE);
        Description := GLAcc_ext.Name;
        "Gen. Prod. Posting Group" := GLAcc_ext."Gen. Prod. Posting Group";
        "VAT Prod. Posting Group" := GLAcc_ext."VAT Prod. Posting Group";
        "Tax Group Code" := GLAcc_ext."Tax Group Code";
        "Allow Invoice Disc." := NOT GLAcc_ext."IBA.IRPF.InvoiceDiscountAllowed_ext"("No.");
        "Allow Item Charge Assignment" := FALSE;
        InitDeferralCode_ext;
        IF (PurchHeader_ext."IBA.IRPF.Tipo perceptor" <> '') AND (PurchHeader_ext."IBA.IRPF.Clave percepcion" <> '') THEN "IBA.IRPF.Sujeto" := TRUE;
        IF GLAcc_ext."IBA.IRPF.Retencion venta" THEN "IBA.IRPF.Lin. retencion" := TRUE;
    end;

    local procedure InitDeferralCode_ext()
    var
        myInt: Integer;
    begin
        IF "Document Type" IN ["Document Type"::Order, "Document Type"::Invoice, "Document Type"::"Credit Memo", "Document Type"::"Return Order"] THEN
            CASE Type OF
                Type::"G/L Account":
                    VALIDATE("Deferral Code", GLAcc_ext."Default Deferral Template Code");
                Type::Item:
                    VALIDATE("Deferral Code", Item_ext."Default Deferral Template Code");
            END;
    end;

    procedure "IBA.IRPF.CrearAutoLinRetencion"(w_ParamRecLinCompra: Record "Purchase Line")
    var
        NoLin: Integer;
        Imp: Decimal;
        Qty: Decimal;
        w_recTipoPercep: Record "IBA.IRPF.Tipo de Perceptor";
        InmueblesProv: Record "IBA.IRPF.Inmuebles proveedores";
        locPurchaseLine: record "Purchase Line";
    begin
        Qty := 0;
        //WITH w_ParamRecLinCompra DO BEGIN
        //ATP - Quito mensaje
        //Message('inicio crearautolinretencion');
        //GetPurchHeader_ext;
        PurchHeader_ext.GET(w_ParamRecLinCompra."Document Type", w_ParamRecLinCompra."Document No.");
        IF PurchHeader_ext."Currency Code" = '' THEN
            Currency_ext.InitRoundingPrecision
        ELSE BEGIN
            PurchHeader_ext.TESTFIELD("Currency Factor");
            Currency_ext.GET(PurchHeader_ext."Currency Code");
            Currency_ext.TESTFIELD("Amount Rounding Precision");
        END;
        PurchHeader_ext.TESTFIELD("IBA.IRPF.Tipo perceptor");
        PurchHeader_ext.TESTFIELD("IBA.IRPF.Clave percepcion");
        IF (w_recTipoPercep.GET(PurchHeader_ext."IBA.IRPF.Tipo perceptor")) AND (w_recTipoPercep."Requiere subclave") THEN PurchHeader_ext.TESTFIELD("IBA.IRPF.Subclave percepcion");
        ClaveRet.RESET;
        ClaveRet.SETRANGE("Tipo de Perceptor", PurchHeader_ext."IBA.IRPF.Tipo perceptor");
        ClaveRet.SETRANGE(Codigo, PurchHeader_ext."IBA.IRPF.Clave percepcion");
        ClaveRet.SETRANGE("Cod. pais/region", PurchHeader_ext."Pay-to Country/Region Code");
        IF NOT (PurchHeader_ext."Due Date" < PurchHeader_ext."IBA.IRPF.Fecha valid. Cer no r") THEN
            ClaveRet.SETRANGE("Certificado N.R. en vigor", FALSE)
        ELSE
            ClaveRet.SETRANGE("Certificado N.R. en vigor", TRUE);
        IF ClaveRet.FINDFIRST THEN BEGIN
#pragma warning disable AL0603
            if "IBA.IRPF.ExistIRPFLine"(w_ParamRecLinCompra."Document Type", w_ParamRecLinCompra."Document No.") then begin
#pragma warning restore AL0603
                locPurchaseLine.Reset();
                locPurchaseLine.SetRange("Document Type", w_ParamRecLinCompra."Document Type");
                locPurchaseLine.SetRange("Document No.", w_ParamRecLinCompra."Document No.");
                locPurchaseLine.SetRange("IBA.IRPF.Lin. retencion", true);
                if locPurchaseLine.FindFirst() then begin
                    locPurchaseLine.Delete();
                end;
            end;
            locPurchaseLine.init;
            PurchHeader_ext.CALCFIELDS("IBA.IRPF.Calculo base");
            //Imp := -PurchHeader_ext."IBA.IRPF.Calculo base"; //original
#pragma warning disable AL0603
            Imp := -"IBA.IRPF.CalculateBase"(PurchHeader_ext."No.", PurchHeader_ext."Document Type");
#pragma warning restore AL0603
            locPurchaseLine.VALIDATE("Document Type", PurchHeader_ext."Document Type");
            locPurchaseLine.VALIDATE("Document No.", PurchHeader_ext."No.");
            NoLin := "IBA.IRPF.TraerNoLinea" + 10000;
            locPurchaseLine.VALIDATE("Line No.", NoLin);
            locPurchaseLine.insert(true);
            locPurchaseLine.VALIDATE("Buy-from Vendor No.", PurchHeader_ext."Buy-from Vendor No.");
            locPurchaseLine.VALIDATE(Type, Type::"G/L Account");
            ClaveRet.TESTFIELD("Cta. retencion");
            locPurchaseLine.VALIDATE("No.", ClaveRet."Cta. retencion");
            IF SubClaveRet.GET(PurchHeader_ext."IBA.IRPF.Tipo perceptor", ClaveRet."Codigo", PurchHeader_ext."IBA.IRPF.Subclave percepcion") THEN BEGIN
                IF SubClaveRet."% Retencion" <> 0 THEN
                    Qty := SubClaveRet."% Retencion" / 100
                ELSE
                    Qty := ClaveRet."% Retencion" / 100;
            END
            ELSE
                //locPurchaseLine.VALIDATE(Quantity, ClaveRet."% Retencion" / 100);
                Qty := ClaveRet."% Retencion" / 100;
            locPurchaseLine.VALIDATE(Quantity, -Qty);
            locPurchaseLine.VALIDATE("Direct Unit Cost", -Imp);
            locPurchaseLine.VALIDATE("Pay-to Vendor No.", PurchHeader_ext."Pay-to Vendor No.");
            locPurchaseLine.VALIDATE("IBA.IRPF.Tipo perceptor", PurchHeader_ext."IBA.IRPF.Tipo perceptor");
            locPurchaseLine.VALIDATE("IBA.IRPF.Clave percepcion", PurchHeader_ext."IBA.IRPF.Clave percepcion");
            locPurchaseLine.VALIDATE("IBA.IRPF.Subclave percepcion", PurchHeader_ext."IBA.IRPF.Subclave percepcion");
            locPurchaseLine.VALIDATE(Quantity, -Qty);
            locPurchaseLine.VALIDATE("IBA.IRPF.Lin. retencion", TRUE);
            locPurchaseLine.VALIDATE("IBA.IRPF.Sujeto", TRUE);
            IF Proveedor.GET(PurchHeader_ext."Buy-from Vendor No.") THEN BEGIN
                locPurchaseLine."IBA.IRPF.Epigrafes modelo 111" := Proveedor."IBA.IRPF.Epigrafes modelo 111";
                locPurchaseLine."IBA.IRPF.Modo perc. M111-180" := Proveedor."IBA.IRPF.Modo percep. M111-180";
                locPurchaseLine."IBA.IRPF.No inmueble proveedor" := Proveedor."IBA.IRPF.No. inmueble M180";
                CLEAR(InmueblesProv);
                InmueblesProv.SETRANGE(InmueblesProv."Cod. proveedor", Proveedor."No.");
                InmueblesProv.SETRANGE(InmueblesProv."Alquiler vigente", TRUE);
                IF InmueblesProv.COUNT > 1 THEN MESSAGE('Existe %1 inmuebles con alquiler activo para este proveedor, ha seleccionado el Nº inmueble %2', InmueblesProv.COUNT, Proveedor."IBA.IRPF.No. inmueble M180");
            END;
            locPurchaseLine.modify(true);
            //locPurchaseLine.Insert(true);
        END;
        //END;
    end;

    procedure "IBA.IRPF.TraerNoLinea"(): Integer
    var
        RLinCompra: Record "Purchase Line";
    begin
        "IBA.IRPF.GetPurchHeader_ext";
        RLinCompra.SETRANGE("Document Type", PurchHeader_ext."Document Type");
        RLinCompra.SETRANGE("Document No.", PurchHeader_ext."No.");
        IF RLinCompra.FINDLAST THEN
            EXIT(RLinCompra."Line No.")
        ELSE
            EXIT(0);
    end;

    procedure "IBA.IRPF.ExistIRPFLine"(p_DocType: Option Quote,Order,Invoice,"Credit Memo","Blanket Order","Return Order";
    p_DocNo: Code[20]): Boolean //IBA NPC Pasar a BC14
    var
        locPurchLine: record "Purchase Line";
    begin
        locPurchLine.reset;
        locPurchLine.SetRange("Document Type", p_DocType);
        locPurchLine.SetRange("Document No.", p_DocNo);
        locPurchLine.SetRange("IBA.IRPF.Lin. retencion", true);
        exit(locPurchLine.FindFirst());
    end;

    procedure "IBA.IRPF.CalculateBase"(p_DocumentNo: Code[20];
    p_DocumentType: Option Quote,Order,Invoice,"Credit Memo","Blanket Order","Return Order") r_Base: Decimal //IBA NPC Pasar a BC14
    var
        locPurchLine: record "Purchase Line";
    begin
        locPurchLine.reset;
        locPurchLine.SetRange("Document No.", p_DocumentNo);
        locPurchLine.SetRange("Document Type", p_DocumentType);
        locPurchLine.SetRange("IBA.IRPF.Sujeto", true);
        locPurchLine.CalcSums(Amount);
        r_Base := locPurchLine.Amount;
    end;

    var
        PurchHeader_ext: Record "Purchase Header";
        PurchLine_ext: Record "Purchase Line";
        Currency_ext: Record Currency;
        GLAcc_ext: Record "G/L Account";
        Item_ext: Record Item;
        ClaveRet: Record "IBA.IRPF.Claves de Percepcion";
        TxtIBER001: Label 'La cuenta debería ser %1.';
        TxtIBER002: Label 'Para indicar la subclave, previamente debe establecer la clave de percepción.';
        Proveedor: Record Vendor;
        InmProv: Record "IBA.IRPF.Inmuebles proveedores";
        SubClaveRet: Record "IBA.IRPF.Subclaves Percepcion";
}
