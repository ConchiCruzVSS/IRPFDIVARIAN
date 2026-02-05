tableextension 70004 "IBA.IRPF.Invoice Post. Buffer" extends "Invoice Posting Buffer"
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
        }
        field(70002; "IBA.IRPF.Lin. retencion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Lín. retención';
            Description = 'IRPF';
        }
        field(70003; "IBA.IRPF.Subclave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Subclave percepcion';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo perceptor"), "Clave percepcion" = FIELD("IBA.IRPF.Clave percepcion"));
        }
        field(70004; "IBA.IRPF.Epigrafes modelo 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Epígrafes modelo 111';
            Description = 'IRPF';
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70005; "IBA.IRPF.Modo perc. M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
    }
    procedure PreparePurchase_ext(PurchLine: Record "Purchase Line");
    var
    begin
        CLEAR(Rec);
        Rec.Type := PurchLine.Type;
        Rec."System-Created Entry" := TRUE;
        Rec."Gen. Bus. Posting Group" := PurchLine."Gen. Bus. Posting Group";
        Rec."Gen. Prod. Posting Group" := PurchLine."Gen. Prod. Posting Group";
        Rec."VAT Bus. Posting Group" := PurchLine."VAT Bus. Posting Group";
        Rec."VAT Prod. Posting Group" := PurchLine."VAT Prod. Posting Group";
        Rec."VAT Calculation Type" := PurchLine."VAT Calculation Type";
        Rec."Global Dimension 1 Code" := PurchLine."Shortcut Dimension 1 Code";
        Rec."Global Dimension 2 Code" := PurchLine."Shortcut Dimension 2 Code";
        Rec."Dimension Set ID" := PurchLine."Dimension Set ID";
        Rec."Job No." := PurchLine."Job No.";
        Rec."VAT %" := PurchLine."VAT %" + PurchLine."EC %";
        Rec."VAT Difference" := PurchLine."VAT Difference";
        Rec."IBA.IRPF.Tipo perceptor" := "IBA.IRPF.Tipo perceptor";
        Rec."IBA.IRPF.Clave percepcion" := "IBA.IRPF.Clave percepcion";
        Rec."IBA.IRPF.Lin. retencion" := "IBA.IRPF.Lin. retencion";
        Rec."IBA.IRPF.Subclave percepcion" := "IBA.IRPF.Subclave percepcion";
        IF Rec.Type = Rec.Type::"Fixed Asset" THEN BEGIN
            Rec."FA Posting Date" := PurchLine."FA Posting Date";
            Rec."Depreciation Book Code" := PurchLine."Depreciation Book Code";
            Rec."Depr. until FA Posting Date" := PurchLine."Depr. until FA Posting Date";
            Rec."Duplicate in Depreciation Book" := PurchLine."Duplicate in Depreciation Book";
            Rec."Use Duplication List" := PurchLine."Use Duplication List";
            Rec."FA Posting Type" := PurchLine."FA Posting Type";
            Rec."Depreciation Book Code" := PurchLine."Depreciation Book Code";
            Rec."Salvage Value" := PurchLine."Salvage Value";
            Rec."Depr. Acquisition Cost" := PurchLine."Depr. Acquisition Cost";
            Rec."Maintenance Code" := PurchLine."Maintenance Code";
            Rec."Insurance No." := PurchLine."Insurance No.";
            Rec."Budgeted FA No." := PurchLine."Budgeted FA No.";
        END;
        //IF Rec."VAT Calculation Type" = Rec."VAT Calculation Type"::"Sales Tax" THEN SetSalesTaxForPurchLine(PurchLine); //-RMRC WARNING CU 27
        IF Rec."VAT Calculation Type" = Rec."VAT Calculation Type"::"Sales Tax" THEN CdtPurchPostInv.SetSalesTax(PurchLine, Rec); //+RMRC WARNING CU 27
        //DimMgt_ext.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID", Rec."Global Dimension 1 Code", Rec."Global Dimension 2 Code");
        IF PurchLine."Line Discount %" = 100 THEN BEGIN
            Rec."VAT Base Amount" := 0;
            Rec."VAT Base Amount (ACY)" := 0;
            Rec."VAT Amount" := 0;
            Rec."VAT Amount (ACY)" := 0;
        END;
    end;

    var
        DimMgt_ext: Codeunit DimensionManagement;
        CdtPurchPostInv: codeunit "Purch. Post Invoice";
}
