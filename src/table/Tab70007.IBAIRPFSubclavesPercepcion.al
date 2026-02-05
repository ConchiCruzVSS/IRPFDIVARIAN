table 70007 "IBA.IRPF.Subclaves Percepcion"
{
    Caption = 'Subclaves de Percepción';

    fields
    {
        field(70000; "Tipo de Perceptor"; Code[10])
        {
            Caption = 'Tipo de Perceptor';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Tipo de Perceptor";
        }
        field(70001; "Clave percepcion"; Code[10])
        {
            Caption = 'Clave percepción';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Claves de Percepcion"."Codigo" WHERE("Tipo de Perceptor" = FIELD("Tipo de Perceptor"));
        }
        field(70002; Codigo; Code[10])
        {
            Caption = 'Código';
            DataClassification = CustomerContent;
        }
        field(70003; Descripcion; Text[30])
        {
            Caption = 'Descripción';
            DataClassification = CustomerContent;
        }
        field(70004; "% Retencion"; Decimal)
        {
            Caption = '% Retención';
            DataClassification = CustomerContent;
        }
        field(70005; "% Retencion venta"; Decimal)
        {
            Caption = '% Retención venta';
            DataClassification = CustomerContent;
        }
        field(70006; "Obliga. rellenar Seg. Social"; Boolean)
        {
            Caption = 'Obliga. rellenar Seg. Social';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(key1; "Tipo de Perceptor", "Clave percepcion", Codigo)
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Tipo de Perceptor", "Clave percepcion", Codigo, Descripcion, "% Retencion")
        {
        }
    }
}
