tableextension 70018 "IBA.IRPF.Sales Line" extends "Sales Line"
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
                "IBA.IRPF.GetSalesHeader_ext";
                SalesHeader_ext.TESTFIELD("IBA.IRPF.Tipo perceptor");
                if "IBA.IRPF.Clave percepcion" <> '' then begin
                    ClaveRet.RESET;
                    ClaveRet.SETRANGE("Tipo de Perceptor", SalesHeader_ext."IBA.IRPF.Tipo perceptor");
                    ClaveRet.SETRANGE(Codigo, SalesHeader_ext."IBA.IRPF.Clave percepcion");
                    ClaveRet.SETRANGE("Cod. pais/region", SalesHeader_ext."Sell-to Country/Region Code");
                    ClaveRet.SETRANGE("Alquiler venta", true);
                    if ClaveRet.FINDFIRST then begin
                        if ClaveRet."Cta. retencion facturas venta" <> "No." then ERROR(TxtIBER001, ClaveRet."Cta. retencion facturas venta");
                        if "IBA.IRPF.Subclave percepcion" <> '' then begin
                            if SubClaveRet.GET("IBA.IRPF.Subclave percepcion", "IBA.IRPF.Clave percepcion") then if SubClaveRet."% Retencion" <> 0 then VALIDATE(Quantity, SubClaveRet."% Retencion venta" / 100);
                        end
                        else begin
                            VALIDATE(Quantity, ClaveRet."% Retencion venta" / 100);
                        end;
                    end;
                end;
                if ("IBA.IRPF.Clave percepcion" = '') or ("IBA.IRPF.Clave percepcion" <> xRec."IBA.IRPF.Clave percepcion") then "IBA.IRPF.Subclave percepcion" := '';
            end;
        }
        field(70002; "IBA.IRPF.Lin. retencion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Lín. retención';
            Description = 'IRPF';
        }
        field(70003; "IBA.IRPF.Sujeto IRPF"; Boolean)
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
                if "IBA.IRPF.Subclave percepcion" <> '' then if SubClaveRet.GET("IBA.IRPF.Subclave percepcion", "IBA.IRPF.Clave percepcion") then if SubClaveRet."% Retencion" <> 0 then VALIDATE(Quantity, SubClaveRet."% Retencion" / 100);
            end;
        }
        field(70005; "IBA.IRPF.Modo percep. M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70006; "IBA.IRPF.Epigrafes modelo 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Epígrafes Mod. 111';
            Description = 'IRPF';
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
    }
    procedure "IBA.IRPF.CrearAutoLinRetencion"(w_ParamRecLinVenta: Record "Sales Line")
    var
        NoLin: Integer;
        Imp: Decimal;
        w_recTipoPercep: Record "IBA.IRPF.Tipo de Perceptor";
        Client: Record Customer;
        locSalesLine: record "Sales Line";
    begin
        //GetSalesHeader_ext;
        SalesHeader_ext.get(w_ParamRecLinVenta."Document Type", w_ParamRecLinVenta."Document No.");
        SalesHeader_ext.TESTFIELD("IBA.IRPF.Tipo perceptor");
        SalesHeader_ext.TESTFIELD("IBA.IRPF.Clave percepcion");
        IF (w_recTipoPercep.GET(SalesHeader_ext."IBA.IRPF.Tipo perceptor")) AND (w_recTipoPercep."Requiere subclave") THEN SalesHeader_ext.TESTFIELD("IBA.IRPF.Subclave percepcion");
        ClaveRet.RESET;
        ClaveRet.SETRANGE(Codigo, SalesHeader_ext."IBA.IRPF.Clave percepcion");
        ClaveRet.SETRANGE("Cod. pais/region", SalesHeader_ext."Bill-to Country/Region Code");
        IF ClaveRet.FINDFIRST THEN BEGIN
#pragma warning disable AL0603
            if "IBA.IRPF.ExistIRPFLine"(w_ParamRecLinVenta."Document Type", w_ParamRecLinVenta."Document No.") then begin
#pragma warning restore AL0603
                locSalesLine.reset;
                locSalesLine.SetRange("Document Type", w_ParamRecLinVenta."Document Type");
                locSalesLine.SetRange("Document No.", w_ParamRecLinVenta."Document No.");
                locSalesLine.SetRange("IBA.IRPF.Lin. retencion", true);
                if locSalesLine.FindFirst() then begin
                    locSalesLine.Delete();
                end
            end;
            locSalesLine.init;
            locSalesLine.VALIDATE("Document Type", SalesHeader_ext."Document Type");
            locSalesLine.VALIDATE("Document No.", SalesHeader_ext."No.");
            NoLin := "IBA.IRPF.TraerNoLinea"() + 10000;
            locSalesLine.VALIDATE("Line No.", NoLin);
            locSalesLine.VALIDATE("Sell-to Customer No.", SalesHeader_ext."Sell-to Customer No.");
            locSalesLine.VALIDATE(Type, w_ParamRecLinVenta.Type::"G/L Account");
            ClaveRet.TESTFIELD("Cta. retencion facturas venta");
            locSalesLine.VALIDATE("No.", ClaveRet."Cta. retencion facturas venta");
            locSalesLine.VALIDATE("Bill-to Customer No.", SalesHeader_ext."Bill-to Customer No.");
            locSalesLine.VALIDATE("IBA.IRPF.Tipo perceptor", SalesHeader_ext."IBA.IRPF.Tipo perceptor");
            locSalesLine.VALIDATE("IBA.IRPF.Clave percepcion", SalesHeader_ext."IBA.IRPF.Clave percepcion");
            locSalesLine.VALIDATE("IBA.IRPF.Subclave percepcion", SalesHeader_ext."IBA.IRPF.Subclave percepcion");
            locSalesLine.VALIDATE("IBA.IRPF.Lin. retencion", TRUE);
            locSalesLine.VALIDATE("IBA.IRPF.Sujeto IRPF", TRUE);
            IF Client.GET(SalesHeader_ext."Sell-to Customer No.") THEN BEGIN
                locSalesLine."IBA.IRPF.Modo percep. M111-180" := Client."IBA.IRPF.Modo percep M111-180";
            END;
            IF SubClaveRet.GET(SalesHeader_ext."IBA.IRPF.Tipo perceptor", SalesHeader_ext."IBA.IRPF.Clave percepcion", SalesHeader_ext."IBA.IRPF.Subclave percepcion") THEN BEGIN
                IF SubClaveRet."% Retencion venta" <> 0 THEN
                    locSalesLine.VALIDATE(Quantity, SubClaveRet."% Retencion venta" / 100)
                ELSE
                    locSalesLine.VALIDATE(Quantity, ClaveRet."% Retencion venta" / 100);
            END
            ELSE
                locSalesLine.VALIDATE(Quantity, ClaveRet."% Retencion" / 100);
            locSalesLine.VALIDATE(Quantity, -locSalesLine.Quantity);
            SalesHeader_ext.CALCFIELDS("IBA.IRPF.Calculo base");
            //Imp := SalesHeader_ext."IBA.IRPF.Calculo base";//original
#pragma warning disable AL0603
            Imp := "IBA.IRPF.CalculateBase"(SalesHeader_ext."No.", SalesHeader_ext."Document Type");
#pragma warning restore AL0603
            locSalesLine.VALIDATE("Unit Price", -Imp);
            locSalesLine.INSERT;
        END;
    end;

    procedure "IBA.IRPF.TraerNoLinea"(): Integer
    var
        RLinCompra: Record "Sales Line";
    begin
        "IBA.IRPF.GetSalesHeader_ext";
        RLinCompra.SETRANGE("Document Type", SalesHeader_ext."Document Type");
        RLinCompra.SETRANGE("Document No.", SalesHeader_ext."No.");
        IF RLinCompra.FINDLAST THEN
            EXIT(RLinCompra."Line No.")
        ELSE
            EXIT(0);
    end;

    procedure "IBA.IRPF.GetSalesHeader_ext"();
    var
        myInt: Integer;
    begin
        /*SalesLine_ext.SetRange("Document Type");
            SalesLine_ext.SetRange("No.");
            SalesLine_ext.TestField("Document No.");
            IF ("Document Type" <> SalesHeader_ext."Document Type") OR ("Document No." <> SalesHeader_ext."No.") THEN BEGIN
                SalesHeader_ext.GET("Document Type", "Document No.");
                IF SalesHeader_ext."Currency Code" = '' THEN
                    Currency_ext.InitRoundingPrecision
                ELSE BEGIN
                    SalesHeader_ext.TESTFIELD("Currency Factor");
                    Currency_ext.GET(SalesHeader_ext."Currency Code");
                    Currency_ext.TESTFIELD("Amount Rounding Precision");
                END;
            END;*/
        SalesHeader_ext.GET("Document Type", "Document No.");
        IF SalesHeader_ext."Currency Code" = '' THEN
            Currency_ext.InitRoundingPrecision
        ELSE BEGIN
            SalesHeader_ext.TESTFIELD("Currency Factor");
            Currency_ext.GET(SalesHeader_ext."Currency Code");
            Currency_ext.TESTFIELD("Amount Rounding Precision");
        END;
    end;

    local procedure CopyFromGLAccount_ext()
    var
    begin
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
        IF (SalesHeader_ext."IBA.IRPF.Tipo perceptor" <> '') AND (SalesHeader_ext."IBA.IRPF.Clave percepcion" <> '') THEN "IBA.IRPF.Sujeto IRPF" := TRUE;
        IF GLAcc_ext."IBA.IRPF.Retencion venta" THEN "IBA.IRPF.Lin. retencion" := TRUE;
    end;

    local procedure InitDeferralCode_ext()
    var
    begin
        IF "Document Type" IN ["Document Type"::Order, "Document Type"::Invoice, "Document Type"::"Credit Memo", "Document Type"::"Return Order"] THEN
            CASE Type OF
                Type::"G/L Account":
                    VALIDATE("Deferral Code", GLAcc_ext."Default Deferral Template Code");
                Type::Item:
                    VALIDATE("Deferral Code", Item_ext."Default Deferral Template Code");
                Type::Resource:
                    VALIDATE("Deferral Code", Res_ext."Default Deferral Template Code");
            END;
    end;

    procedure "IBA.IRPF.ExistIRPFLine"(p_DocType: Option Quote,Order,Invoice,"Credit Memo","Blanket Order","Return Order";
    p_DocNo: Code[20]): Boolean //IBA NPC Pasar a BC14
    var
        locSalesLine: record "Sales Line";
    begin
        locSalesLine.reset;
        locSalesLine.SetRange("Document Type", p_DocType);
        locSalesLine.SetRange("Document No.", p_DocNo);
        locSalesLine.SetRange("IBA.IRPF.Lin. retencion", true);
        exit(locSalesLine.FindFirst());
    end;

    procedure "IBA.IRPF.CalculateBase"(p_DocumentNo: Code[20];
    p_DocumentType: Option Quote,Order,Invoice,"Credit Memo","Blanket Order","Return Order") r_Base: Decimal //IBA NPC Pasar a BC14 
    var
        locSalesLine: record "Sales Line";
    begin
        locSalesLine.reset;
        locSalesLine.SetRange("Document No.", p_DocumentNo);
        locSalesLine.SetRange("Document Type", p_DocumentType);
        locSalesLine.SetRange("IBA.IRPF.Sujeto IRPF", true);
        locSalesLine.CalcSums(Amount);
        r_Base := locSalesLine.Amount;
    end;

    var
        SalesHeader_ext: Record "Sales Header";
        SalesLine_ext: Record "Sales Line";
        Currency_ext: Record Currency;
        GLAcc_ext: Record "G/L Account";
        Item_ext: Record Item;
        Res_ext: Record Resource;
        ClaveRet: Record "IBA.IRPF.Claves de Percepcion";
        Proveedor: Record Vendor;
        SubClaveRet: Record "IBA.IRPF.Subclaves Percepcion";
        TxtIBER001: Label 'La cuenta debería ser %1.';
        TxtIBER002: Label 'Para indicar la subclave, previamente debe establecer la clave de percepción.';
}
