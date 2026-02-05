tableextension 70013 "IBA.IRPF.Sales Cr.Memo Header" extends "Sales Cr.Memo Header"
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
            CalcFormula = - Sum("Sales Invoice Line"."Line Amount" WHERE("Document No." = FIELD("No."), "IBA.IRPF.Lin. retencion" = CONST(true)));
            Description = 'IRPF';
            FieldClass = FlowField;
        }
        field(70003; "IBA.IRPF.Calculo base"; Decimal)
        {
            Caption = 'Cálculo base IRPF';
            CalcFormula = Sum("Sales Invoice Line"."Line Amount" WHERE("Document No." = FIELD("No."), "IBA.IRPF.Sujeto" = CONST(true)));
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
    }
}
