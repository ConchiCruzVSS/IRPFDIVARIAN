tableextension 70001 "IBA.IRPF.Gen. Journal Line" extends "Gen. Journal Line"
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
                if w_recClaveRet.GET("IBA.IRPF.Clave percepcion") then begin
                    "Account Type" := "Account Type"::"G/L Account";
                    "Account No." := w_recClaveRet."Cta. retencion";
                end;
                if ("IBA.IRPF.Clave percepcion" = '') or ("IBA.IRPF.Clave percepcion" <> xRec."IBA.IRPF.Clave percepcion") then "IBA.IRPF.Subclave percepcion" := '';
            end;
        }
        field(70002; "IBA.IRPF.Base retencion"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Base retención';
            Description = 'IRPF';

            trigger OnValidate();
            begin
                if ("IBA.IRPF.Tipo ficha 111" = "IBA.IRPF.Tipo ficha 111"::Recurso) and ("IBA.IRPF.Base retencion" <> 0) and ("IBA.IRPF.Retencion recursos" <> 0) then VALIDATE("Credit Amount", "IBA.IRPF.Base retencion" * ("IBA.IRPF.Retencion recursos" / 100));
            end;
        }
        field(70003; "IBA.IRPF.C.P."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'C.P.';
            Description = 'IRPF';
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }
        field(70004; "IBA.IRPF.Lin. retencion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Lín. retención';
            Description = 'IRPF';
        }
        field(70005; "IBA.IRPF.Subclave percepcion"; Code[10])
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
            end;
        }
        field(70006; "IBA.IRPF.Seguridad social"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Seguridad social';
            Description = 'IRPF';
        }
        field(70007; "IBA.IRPF.Percepto"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Perceptor';
            Description = 'IRPF';

            trigger OnLookup();
            begin
                if "IBA.IRPF.Tipo ficha 111" = "IBA.IRPF.Tipo ficha 111"::Proveedor then begin
                    CLEAR(ListaProv);
                    ListaProv.LOOKUPMODE := true;
                    if ListaProv.RUNMODAL = ACTION::LookupOK then begin
                        ListaProv.GETRECORD(Proveed);
                        VALIDATE("IBA.IRPF.Percepto", Proveed."No.");
                    end;
                end
                else if "IBA.IRPF.Tipo ficha 111" = "IBA.IRPF.Tipo ficha 111"::Recurso then begin
                    CLEAR(ListaRec);
                    ListaRec.LOOKUPMODE := true;
                    if ListaRec.RUNMODAL = ACTION::LookupOK then begin
                        ListaRec.GETRECORD(Recur);
                        VALIDATE("IBA.IRPF.Percepto", Recur."No.");
                    end;
                end;
            end;

            trigger OnValidate();
            var
                w_recProv: Record Vendor;
            begin
                if "IBA.IRPF.Tipo ficha 111" = "IBA.IRPF.Tipo ficha 111"::Proveedor then begin
                    w_recProv.RESET;
                    if w_recProv.GET("IBA.IRPF.Percepto") then begin
                        "IBA.IRPF.Tipo perceptor" := w_recProv."IBA.IRPF.Tipo de Perceptor";
                        "IBA.IRPF.Clave percepcion" := w_recProv."IBA.IRPF.Clave de Percepcion";
                        "IBA.IRPF.Subclave percepcion" := w_recProv."IBA.IRPF.Subclave percepcion";
                        "IBA.IRPF.Modo perc. M111-180" := w_recProv."IBA.IRPF.Modo percep. M111-180";
                        "IBA.IRPF.Epigrafes modelo 111" := w_recProv."IBA.IRPF.Epigrafes modelo 111";
                        VALIDATE("IBA.IRPF.C.P.", w_recProv."Post Code");
                    end
                    else begin
                        if "IBA.IRPF.Percepto" <> '' then ERROR('El proveedor %1 no existe', "IBA.IRPF.Percepto");
                        "IBA.IRPF.Tipo perceptor" := '';
                        "IBA.IRPF.Clave percepcion" := '';
                        "IBA.IRPF.Subclave percepcion" := '';
                        "IBA.IRPF.Modo perc. M111-180" := "IBA.IRPF.Modo perc. M111-180"::" ";
                        "IBA.IRPF.Epigrafes modelo 111" := "IBA.IRPF.Epigrafes modelo 111"::" ";
                        "IBA.IRPF.C.P." := '';
                    end;
                end
                else if "IBA.IRPF.Tipo ficha 111" = "IBA.IRPF.Tipo ficha 111"::Recurso then begin
                    w_recRec.RESET;
                    if w_recRec.GET("IBA.IRPF.Percepto") then begin
                        "IBA.IRPF.Tipo perceptor" := w_recRec."IBA.IRPF.Tipo de Perceptor";
                        "IBA.IRPF.Clave percepcion" := w_recRec."IBA.IRPF.Clave de Percepcion";
                        "IBA.IRPF.Subclave percepcion" := w_recRec."IBA.IRPF.Subclave percepcion";
                        "IBA.IRPF.Modo perc. M111-180" := w_recRec."IBA.IRPF.Modo perc. M111-180";
                        "IBA.IRPF.Epigrafes modelo 111" := w_recRec."IBA.IRPF.Epigrafes modelo 111";
                        "IBA.IRPF.Retencion recursos" := w_recRec."IBA.IRPF.% Retencion recursos";
                        VALIDATE("IBA.IRPF.C.P.", w_recRec."Post Code");
                    end
                    else begin
                        if "IBA.IRPF.Percepto" <> '' then ERROR('El recurso %1 no existe', "IBA.IRPF.Percepto");
                        "IBA.IRPF.Tipo perceptor" := '';
                        "IBA.IRPF.Clave percepcion" := '';
                        "IBA.IRPF.Subclave percepcion" := '';
                        "IBA.IRPF.Modo perc. M111-180" := "IBA.IRPF.Modo perc. M111-180"::" ";
                        "IBA.IRPF.Epigrafes modelo 111" := "IBA.IRPF.Epigrafes modelo 111"::" ";
                        "IBA.IRPF.Retencion recursos" := 0;
                        "IBA.IRPF.C.P." := '';
                    end;
                end
                else begin
                    "IBA.IRPF.Tipo perceptor" := '';
                    "IBA.IRPF.Clave percepcion" := '';
                    "IBA.IRPF.Subclave percepcion" := '';
                    "IBA.IRPF.Modo perc. M111-180" := "IBA.IRPF.Modo perc. M111-180"::" ";
                    "IBA.IRPF.Epigrafes modelo 111" := "IBA.IRPF.Epigrafes modelo 111"::" ";
                    "IBA.IRPF.Retencion recursos" := 0;
                    "IBA.IRPF.C.P." := '';
                end;
            end;
        }
        field(70008; "IBA.IRPF.Retencion recursos"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Retención recursos';
            Description = 'IRPF';
        }
        field(70009; "IBA.IRPF.Epigrafes modelo 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Epígrafes modelo 111';
            Description = 'IRPF';
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70010; "IBA.IRPF.Modo perc. M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70011; "IBA.IRPF.Tipo ficha 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Tipo ficha 111';
            Description = 'IRPF';
            OptionMembers = " ",Recurso,Proveedor;
        }
        field(70012; "IBA.IRPF.Sujeto"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sujeta IRPF';
            Description = 'IRPF';
        }
    }
    var
        GenJnlBatch_ext: Record "Gen. Journal Batch";
        w_recClaveRet: Record "IBA.IRPF.Claves de Percepcion";
        TxtIBER002: Label 'Para indicar la subclave, previamente debe establecer la clave de percepción.';
        ListaProv: Page "Vendor List";
        ListaRec: Page "Resource List";
        Proveed: Record Vendor;
        Recur: Record Resource;
        w_recRec: Record Resource;

    procedure "IBA.IRPF.Comprueba"()
    VAR
        LinDiario: Record "Gen. Journal Line";
    BEGIN
        CLEAR(LinDiario);
        LinDiario.SETRANGE(LinDiario."Journal Template Name", "Journal Template Name");
        LinDiario.SETRANGE(LinDiario."Journal Batch Name", "Journal Batch Name");
        LinDiario.SETRANGE(LinDiario."IBA.IRPF.Lin. retencion", true);
        if LinDiario.FINDSET then
            repeat
                if ("IBA.IRPF.Epigrafes modelo 111" <> "IBA.IRPF.Epigrafes modelo 111"::" ") and ("IBA.IRPF.Modo perc. M111-180" = "IBA.IRPF.Modo perc. M111-180"::" ") then ERROR('En modelo 111 es obligatorio indicar tipo de percepci¢n dinerario o especie. Proceda a su introducci¢n en l¡nea %1', LinDiario."Line No.");
            until LinDiario.NEXT = 0;
    END;

    procedure "IBA.IRPF.CopyFromInvoicePostBuffer_ext"(InvoicePostBuffer: Record "Invoice Posting Buffer")
    var
        myInt: Integer;
    begin
        "Account No." := InvoicePostBuffer."G/L Account";
        "System-Created Entry" := InvoicePostBuffer."System-Created Entry";
        "Gen. Bus. Posting Group" := InvoicePostBuffer."Gen. Bus. Posting Group";
        "Gen. Prod. Posting Group" := InvoicePostBuffer."Gen. Prod. Posting Group";
        "VAT Bus. Posting Group" := InvoicePostBuffer."VAT Bus. Posting Group";
        "VAT Prod. Posting Group" := InvoicePostBuffer."VAT Prod. Posting Group";
        "Tax Area Code" := InvoicePostBuffer."Tax Area Code";
        "Tax Liable" := InvoicePostBuffer."Tax Liable";
        "Tax Group Code" := InvoicePostBuffer."Tax Group Code";
        "Use Tax" := InvoicePostBuffer."Use Tax";
        Quantity := InvoicePostBuffer.Quantity;
        "VAT %" := InvoicePostBuffer."VAT %";
        "VAT Calculation Type" := InvoicePostBuffer."VAT Calculation Type";
        "VAT Posting" := "VAT Posting"::"Manual VAT Entry";
        "Job No." := InvoicePostBuffer."Job No.";
        "Deferral Code" := InvoicePostBuffer."Deferral Code";
        "Deferral Line No." := InvoicePostBuffer."Deferral Line No.";
        Amount := InvoicePostBuffer.Amount;
        "Source Currency Amount" := InvoicePostBuffer."Amount (ACY)";
        "VAT Base Amount" := InvoicePostBuffer."VAT Base Amount";
        "Source Curr. VAT Base Amount" := InvoicePostBuffer."VAT Base Amount (ACY)";
        "VAT Amount" := InvoicePostBuffer."VAT Amount";
        "Source Curr. VAT Amount" := InvoicePostBuffer."VAT Amount (ACY)";
        "VAT Difference" := InvoicePostBuffer."VAT Difference";
        "VAT Base Before Pmt. Disc." := InvoicePostBuffer."VAT Base Before Pmt. Disc.";
        "IBA.IRPF.Tipo perceptor" := InvoicePostBuffer."IBA.IRPF.Tipo perceptor";
        "IBA.IRPF.Clave percepcion" := InvoicePostBuffer."IBA.IRPF.Clave percepcion";
        "IBA.IRPF.Lin. retencion" := InvoicePostBuffer."IBA.IRPF.Lin. retencion";
        "IBA.IRPF.Subclave percepcion" := InvoicePostBuffer."IBA.IRPF.Subclave percepcion";
    end;

    local procedure GetGLAccount_ext()
    var
        GLAcc_ext: Record "G/L Account";
    begin
        GLAcc_ext.GET("Account No.");
        CheckGLAcc_ext(GLAcc_ext);
        IF ReplaceDescription_ext AND (NOT GLAcc_ext."Omit Default Descr. in Jnl.") THEN
            UpdateDescription_ext(GLAcc_ext.Name)
        ELSE IF GLAcc_ext."Omit Default Descr. in Jnl." THEN Description := '';
        IF ("Bal. Account No." = '') OR ("Bal. Account Type" IN ["Bal. Account Type"::"G/L Account", "Bal. Account Type"::"Bank Account"]) THEN BEGIN
            "Posting Group" := '';
            "Salespers./Purch. Code" := '';
            "Payment Terms Code" := '';
            "Payment Method Code" := '';
        END;
        IF "Bal. Account No." = '' THEN "Currency Code" := '';
        IF CopyVATSetupToJnlLines_ext THEN BEGIN
            "Gen. Posting Type" := GLAcc_ext."Gen. Posting Type";
            "Gen. Bus. Posting Group" := GLAcc_ext."Gen. Bus. Posting Group";
            "Gen. Prod. Posting Group" := GLAcc_ext."Gen. Prod. Posting Group";
            "VAT Bus. Posting Group" := GLAcc_ext."VAT Bus. Posting Group";
            "VAT Prod. Posting Group" := GLAcc_ext."VAT Prod. Posting Group";
        END;
        "Tax Area Code" := GLAcc_ext."Tax Area Code";
        "Tax Liable" := GLAcc_ext."Tax Liable";
        "Tax Group Code" := GLAcc_ext."Tax Group Code";
        IF "Posting Date" <> 0D THEN IF "Posting Date" = CLOSINGDATE("Posting Date") THEN ClearPostingGroups_ext;
        VALIDATE("Deferral Code", GLAcc_ext."Default Deferral Template Code");
        IF GLAcc_ext."IBA.IRPF.Retencion compra" THEN "IBA.IRPF.Lin. retencion" := TRUE;
    end;

    local procedure CheckGLAcc_ext(GLAcc: Record "G/L Account")
    var
    begin
        GLAcc.CheckGLAcc;
        IF GLAcc."Direct Posting" OR ("Journal Template Name" = '') OR "System-Created Entry" THEN EXIT;
        IF "Posting Date" <> 0D THEN IF "Posting Date" = CLOSINGDATE("Posting Date") THEN EXIT;
        GLAcc.TESTFIELD("Direct Posting", TRUE);
    end;

    local procedure ReplaceDescription_ext(): Boolean
    var
        myInt: Integer;
    begin
        IF "Bal. Account No." = '' THEN EXIT(TRUE);
        GenJnlBatch_ext.GET("Journal Template Name", "Journal Batch Name");
        EXIT(GenJnlBatch_ext."Bal. Account No." <> '');
    end;

    local procedure UpdateDescription_ext(Name: Text[50])
    var
        myInt: Integer;
    begin
        IF NOT IsAdHocDescription_ext THEN Description := Name;
    end;

    local procedure IsAdHocDescription_ext(): Boolean;
    var
        GLAccount_ext: Record "G/L Account";
        Customer_ext: Record Customer;
        Vendor_ext: Record Vendor;
        BankAccount_ext: Record "Bank Account";
        FixedAsset_ext: Record "Fixed Asset";
        ICPartner_ext: Record "IC Partner";
        Employee_ext: Record Employee;
    begin
        IF Description = '' THEN EXIT(FALSE);
        IF xRec."Account No." = '' THEN EXIT(TRUE);
        CASE xRec."Account Type" OF
            xRec."Account Type"::"G/L Account":
                EXIT(GLAccount_ext.GET(xRec."Account No.") AND (GLAccount_ext.Name <> Description));
            xRec."Account Type"::Customer:
                EXIT(Customer_ext.GET(xRec."Account No.") AND (Customer_ext.Name <> Description));
            xRec."Account Type"::Vendor:
                EXIT(Vendor_ext.GET(xRec."Account No.") AND (Vendor_ext.Name <> Description));
            xRec."Account Type"::"Bank Account":
                EXIT(BankAccount_ext.GET(xRec."Account No.") AND (BankAccount_ext.Name <> Description));
            xRec."Account Type"::"Fixed Asset":
                EXIT(FixedAsset_ext.GET(xRec."Account No.") AND (FixedAsset_ext.Description <> Description));
            xRec."Account Type"::"IC Partner":
                EXIT(ICPartner_ext.GET(xRec."Account No.") AND (ICPartner_ext.Name <> Description));
            xRec."Account Type"::Employee:
                EXIT(Employee_ext.GET(xRec."Account No.") AND (Employee_ext.FullName <> Description));
        END;
        EXIT(FALSE);
    end;

    local procedure CopyVATSetupToJnlLines_ext(): Boolean
    var
    begin
        IF ("Journal Template Name" <> '') AND ("Journal Batch Name" <> '') THEN IF GenJnlBatch_ext.GET("Journal Template Name", "Journal Batch Name") THEN EXIT(GenJnlBatch_ext."Copy VAT Setup to Jnl. Lines");
        EXIT("Copy VAT Setup to Jnl. Lines");
    end;

    local procedure ClearPostingGroups_ext()
    var
        myInt: Integer;
    begin
        "Gen. Posting Type" := "Gen. Posting Type"::" ";
        "Gen. Bus. Posting Group" := '';
        "Gen. Prod. Posting Group" := '';
        "VAT Bus. Posting Group" := '';
        "VAT Prod. Posting Group" := '';
    end;

    procedure "IBA.IRPF.CrearAutoLinRetencion"(p_GenJnlLine: record "Gen. Journal Line")
    var
        NoLin: Integer;
        Imp: Decimal;
        Qty: Decimal;
        ClaveRet: record "IBA.IRPF.Claves de Percepcion";
        SubClaveRet: record "IBA.IRPF.Subclaves Percepcion";
        w_recTipoPercep: Record "IBA.IRPF.Tipo de Perceptor";
        InmueblesProv: Record "IBA.IRPF.Inmuebles proveedores";
        locGenJnlLine: record "Gen. Journal Line";
    begin
        Qty := 0;
        //WITH w_ParamRecLinCompra DO BEGIN
        //ATP - Quito mensaje
        //Message('inicio crearautolinretencion');
        //GetPurchHeader_ext;
        p_GenJnlLine.TESTFIELD("IBA.IRPF.Tipo perceptor");
        p_GenJnlLine.TESTFIELD("IBA.IRPF.Clave percepcion");
        IF (w_recTipoPercep.GET(p_GenJnlLine."IBA.IRPF.Tipo perceptor")) AND (w_recTipoPercep."Requiere subclave") THEN p_GenJnlLine.TESTFIELD("IBA.IRPF.Subclave percepcion");
        ClaveRet.RESET;
        ClaveRet.SETRANGE("Tipo de Perceptor", p_GenJnlLine."IBA.IRPF.Tipo perceptor");
        ClaveRet.SETRANGE(Codigo, p_GenJnlLine."IBA.IRPF.Clave percepcion");
        ClaveRet.SETRANGE("Cod. pais/region", p_GenJnlLine."Country/Region Code");
        /*IF NOT (p_GenJnlLine."Due Date" < p_GenJnlLine."IBA.IRPF.Fecha valid. Cer no r") THEN
                ClaveRet.SETRANGE("Certificado N.R. en vigor", FALSE)
            ELSE
                ClaveRet.SETRANGE("Certificado N.R. en vigor", TRUE);*/
        IF ClaveRet.FINDFIRST THEN BEGIN
            /*if "IBA.IRPF.ExistIRPFLine"(w_ParamRecLinCompra."Document Type", w_ParamRecLinCompra."Document No.") then begin
                      locPurchaseLine.Reset();
                      locPurchaseLine.SetRange("Document Type", w_ParamRecLinCompra."Document Type");
                      locPurchaseLine.SetRange("Document No.", w_ParamRecLinCompra."Document No.");
                      locPurchaseLine.SetRange("IBA.IRPF.Lin. retencion", true);
                      if locPurchaseLine.FindFirst() then begin
                          locPurchaseLine.Delete();
                      end;
                  end;*/
            locGenJnlLine.init;
            locGenJnlLine."Posting Date" := p_GenJnlLine."Posting Date";
            locGenJnlLine."Document Date" := p_GenJnlLine."Posting Date";
            locGenJnlLine."Transaction No." := p_GenJnlLine."Transaction No.";
            locGenJnlLine.validate("Journal Template Name", p_GenJnlLine."Journal Template Name");
            locGenJnlLine.Validate("Journal Batch Name", p_GenJnlLine."Journal Batch Name");
            NoLin := "IBA.IRPF.TraerNoLinea"(p_GenJnlLine) + 10000;
            locGenJnlLine.VALIDATE("Line No.", NoLin);
            //PurchHeader_ext.CALCFIELDS("IBA.IRPF.Calculo base");
            Imp := -"IBA.IRPF.CalcBaseRetencion"(p_GenJnlLine);
            locGenJnlLine.VALIDATE("Document Type", p_GenJnlLine."Document Type");
            locGenJnlLine.VALIDATE("Document No.", p_GenJnlLine."Document No.");
            locGenJnlLine.insert(true);
            locGenJnlLine.VALIDATE("Account Type", "Account Type"::"G/L Account");
            ClaveRet.TESTFIELD("Cta. retencion");
            locGenJnlLine.VALIDATE("Account No.", ClaveRet."Cta. retencion");
            IF SubClaveRet.GET(p_GenJnlLine."IBA.IRPF.Tipo perceptor", ClaveRet."Codigo", p_GenJnlLine."IBA.IRPF.Subclave percepcion") THEN BEGIN
                IF SubClaveRet."% Retencion" <> 0 THEN
                    Qty := SubClaveRet."% Retencion" / 100
                ELSE
                    Qty := ClaveRet."% Retencion" / 100;
            END
            ELSE
                locGenJnlLine.VALIDATE(Quantity, ClaveRet."% Retencion" / 100);
            //locGenJnlLine.VALIDATE(Quantity, -Qty);
            locGenJnlLine.VALIDATE(Amount, (Imp * Qty));
            locGenJnlLine."IBA.IRPF.Base retencion" := Imp;
            //locGenJnlLine.VALIDATE("Pay-to Vendor No.", PurchHeader_ext."Pay-to Vendor No.");
            locGenJnlLine.VALIDATE("IBA.IRPF.Tipo perceptor", p_GenJnlLine."IBA.IRPF.Tipo perceptor");
            locGenJnlLine.VALIDATE("IBA.IRPF.Clave percepcion", p_GenJnlLine."IBA.IRPF.Clave percepcion");
            locGenJnlLine.VALIDATE("IBA.IRPF.Subclave percepcion", p_GenJnlLine."IBA.IRPF.Subclave percepcion");
            //locGenJnlLine.VALIDATE(Quantity, -Qty);
            locGenJnlLine.VALIDATE("IBA.IRPF.Lin. retencion", TRUE);
            locGenJnlLine.VALIDATE("IBA.IRPF.Sujeto", false);
            //IF Proveedor.GET(PurchHeader_ext."Buy-from Vendor No.") THEN BEGIN
            locGenJnlLine."IBA.IRPF.Epigrafes modelo 111" := p_GenJnlLine."IBA.IRPF.Epigrafes modelo 111";
            //locGenJnlLine."IBA.IRPF.Modo perc. M111-180" := p_GenJnlLine."IBA.IRPF.Modo percep. M111-180";
            //locGenJnlLine."IBA.IRPF.No inmueble proveedor" := p_GenJnlLine."IBA.IRPF.No. inmueble M180";
            /*CLEAR(InmueblesProv);
                  InmueblesProv.SETRANGE(InmueblesProv."Cod. proveedor", Proveedor."No.");
                  InmueblesProv.SETRANGE(InmueblesProv."Alquiler vigente", TRUE);
                  IF InmueblesProv.COUNT > 1 THEN
                      MESSAGE('Existe %1 inmuebles con alquiler activo para este proveedor, ha seleccionado el Nº inmueble %2', InmueblesProv.COUNT,
                      Proveedor."IBA.IRPF.No. inmueble M180");*/
            //END;
            locGenJnlLine.modify(true);
            //locPurchaseLine.Insert(true);
        END;
        //END;
    end;

    procedure "IBA.IRPF.CalcBaseRetencion"(p_GenJnlLine: record "Gen. Journal Line"): Decimal;
    var
        locGenJnlLine: record "Gen. Journal Line";
    begin
        locGenJnlLine.reset;
        locGenJnlLine.SetRange("Journal Template Name", p_GenJnlLine."Journal Template Name");
        locGenJnlLine.SetRange("Journal Batch Name", p_GenJnlLine."Journal Batch Name");
        locGenJnlLine.SetRange("IBA.IRPF.Sujeto", true);
        locGenJnlLine.CalcSums(Amount);
        exit(locGenJnlLine.Amount);
    end;

    procedure "IBA.IRPF.TraerNoLinea"(p_GenJnlLine: record "Gen. Journal Line"): Integer
    var
        locGenJnlLine: record "Gen. Journal Line";
    begin
        locGenJnlLine.reset;
        locGenJnlLine.SetRange("Journal Template Name", p_GenJnlLine."Journal Template Name");
        locGenJnlLine.SetRange("Journal Batch Name", p_GenJnlLine."Journal Batch Name");
        if locGenJnlLine.findlast then begin
            exit(locGenJnlLine."Line No.");
        end
    end;
}
