tableextension 70009 "IBA.IRPF.Purchase Header" extends "Purchase Header"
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
                //I - IRPF
                if ("IBA.IRPF.Clave percepcion" = '') or ("IBA.IRPF.Clave percepcion" <> xRec."IBA.IRPF.Clave percepcion") then "IBA.IRPF.Subclave percepcion" := '';
                CLEAR(Claves);
                Claves.SETRANGE(Claves.Codigo, "IBA.IRPF.Clave percepcion");
                Claves.SETRANGE(Claves."Cod. pais/region", "Buy-from Country/Region Code");
                if Claves.FINDFIRST then if Claves."Alquiler venta" then ERROR(TxtIBER003);
                //F - IRPF
            end;
        }
        field(70002; "IBA.IRPF.Importe retenciones"; Decimal)
        {
            Caption = 'Importe retenciones';
            CalcFormula = - Sum("Purchase Line"."Line Amount" WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("No."), "IBA.IRPF.Lin. retencion" = CONST(true)));
            Description = 'IRPF';
            FieldClass = FlowField;
        }
        field(70003; "IBA.IRPF.Calculo base"; Decimal)
        {
            Caption = 'Cálculo base IRPF';
            CalcFormula = Sum("Purchase Line"."Line Amount" WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("No."), "IBA.IRPF.Sujeto" = CONST(true)));
            Description = 'IRPF';
            FieldClass = FlowField;
        }
        field(70004; "IBA.IRPF.Subclave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Subclave percepción';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo perceptor"), "Clave percepcion" = FIELD("IBA.IRPF.Clave percepcion"));

            trigger OnValidate();
            begin
                //I - IRPF
                if ("IBA.IRPF.Clave percepcion" = '') and ("IBA.IRPF.Subclave percepcion" <> '') then begin
                    MESSAGE(TxtIBER002);
                    "IBA.IRPF.Subclave percepcion" := '';
                end;
                if ("IBA.IRPF.Subclave percepcion" <> xRec."IBA.IRPF.Subclave percepcion") and ("IBA.IRPF.Subclave percepcion" <> '') then MESSAGE(TxtIBER005);
                //F - IRPF
            end;
        }
        field(70005; "IBA.IRPF.Cert. no res. entreg."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Certif. no residente entregado';
            Description = 'IRPF';
        }
        field(70006; "IBA.IRPF.Fecha valid. Cer no r"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Fecha validez Cert. no residente';
            Description = 'IRPF';
        }
        field(70007; "IBA.IRPF.Entidad"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Entidad';
            Description = 'IRPF';
            OptionMembers = "Persona jurídica","Persona física";
        }
    }
    var
        TxtIBER002: Label 'Para indicar la subclave, previamente debe establecer la clave de percepción.';
        TxtIBER003: Label 'La clave indicada sólo puede utilizarse en Ventas';
        TxtIBER005: Label 'Ha cambiado la Subclave por defecto. Compruebe que el porcentaje de retención se aplica de forma correcta.';
        Claves: Record "IBA.IRPF.Claves de Percepcion";
}
