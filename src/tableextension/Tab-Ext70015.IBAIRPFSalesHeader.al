tableextension 70015 "IBA.IRPF.Sales Header" extends "Sales Header"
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
                if ("IBA.IRPF.Clave percepcion" = '') or ("IBA.IRPF.Clave percepcion" <> xRec."IBA.IRPF.Clave percepcion") then "IBA.IRPF.Subclave percepcion" := '';
                CLEAR(Claves);
                Claves.SETRANGE(Claves.Codigo, "IBA.IRPF.Clave percepcion");
                Claves.SETRANGE(Claves."Cod. pais/region", "Sell-to Country/Region Code");
                if Claves.FINDFIRST then if not Claves."Alquiler venta" then ERROR(TxtIBER004);
            end;
        }
        field(70002; "IBA.IRPF.Importe retenciones"; Decimal)
        {
            CalcFormula = - Sum("Sales Line"."Line Amount" WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("No."), "IBA.IRPF.Lin. retencion" = CONST(true)));
            Caption = 'Importe retenciones';
            Description = 'IRPF';
            FieldClass = FlowField;
        }
        field(70003; "IBA.IRPF.Calculo base"; Decimal)
        {
            CalcFormula = Sum("Sales Line"."Line Amount" WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("No."), "IBA.IRPF.Sujeto IRPF" = CONST(true)));
            Description = 'IRPF';
            Caption = 'Calculo base IRPF';
            FieldClass = FlowField;
        }
        field(70004; "IBA.IRPF.Subclave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Subclave percepcion';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo perceptor"), "Clave percepcion" = FIELD("IBA.IRPF.Clave percepcion"));

            trigger OnValidate();
            begin
                if ("IBA.IRPF.Clave percepcion" = '') and ("IBA.IRPF.Subclave percepcion" <> '') then begin
                    MESSAGE(TxtIBER002);
                    "IBA.IRPF.Subclave percepcion" := '';
                end;
                if ("IBA.IRPF.Subclave percepcion" <> xRec."IBA.IRPF.Subclave percepcion") and ("IBA.IRPF.Subclave percepcion" <> '') then begin
                    CLEAR(LineasVenta);
                    LineasVenta.SETRANGE(LineasVenta."Document Type", "Document Type");
                    LineasVenta.SETRANGE(LineasVenta."Document No.", "No.");
                    LineasVenta.SETRANGE(LineasVenta."IBA.IRPF.Lin. retencion", true);
                    if LineasVenta.FINDFIRST then
                        ERROR(TxtIBER003)
                    else
                        MESSAGE(TxtIBER005);
                end;
            end;
        }
    }
    procedure "IBA.IRPF.GetCust_ext"(CustNo: Code[20]);
    var
    begin
        IF NOT (("Document Type" = "Document Type"::Quote) AND (CustNo = '')) THEN BEGIN
            IF CustNo <> Cust_ext."No." THEN Cust_ext.GET(CustNo);
        END
        ELSE
            CLEAR(Cust_ext);
    end;

    var
        Cust_ext: Record Customer;
        TxtIBER002: Label 'Para indicar la subclave, previamente debe establecer la clave de percepción.';
        TxtIBER003: Label 'Para cambiar la subclave ha de eliminar previamente las l¡neas de retención';
        TxtIBER004: Label 'La clave indicada sólo puede utilizarse en Compras';
        TxtIBER005: Label 'Ha cambiado la Subclave por defecto. Compruebe que el porcentaje de retención se aplica de forma correcta.';
        LineasVenta: Record "Sales Line";
        Claves: Record "IBA.IRPF.Claves de Percepcion";
}
