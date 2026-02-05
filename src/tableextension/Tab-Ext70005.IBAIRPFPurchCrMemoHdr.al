tableextension 70005 "IBA.IRPF.Purch. Cr. Memo Hdr." extends "Purch. Cr. Memo Hdr."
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
        field(70002; "IBA.IRPF.Importe retenciones"; Decimal)
        {
            Caption = 'Importe retenciones';
            CalcFormula = - Sum("Purch. Cr. Memo Line"."Line Amount" WHERE("Document No." = FIELD("No."), "IBA.IRPF.Lin. retencion" = CONST(true)));
            Description = 'IRPF';
            FieldClass = FlowField;
        }
        field(70003; "IBA.IRPF.Calculo base"; Decimal)
        {
            Caption = 'Cálculo base IRPF';
            CalcFormula = Sum("Purch. Cr. Memo Line"."Line Amount" WHERE("Document No." = FIELD("No."), "IBA.IRPF.Sujeto" = CONST(true)));
            Description = 'IRPF';
            FieldClass = FlowField;
        }
        field(70004; "IBA.IRPF.Subclave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Subclave percepción';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo perceptor"), "Clave percepcion" = FIELD("IBA.IRPF.Clave percepcion"));
        }
        field(70005; "IBA.IRPF.Cert. no res. entreg"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Certif. no residente entregado';
            Description = 'IRPF';
        }
        field(70006; "IBA.IRPF.Fecha valid. Cer no r"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Fecha validez Cert. no resi.';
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
}
