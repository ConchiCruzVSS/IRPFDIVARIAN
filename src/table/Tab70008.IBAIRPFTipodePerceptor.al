table 70008 "IBA.IRPF.Tipo de Perceptor"
{
    Caption = 'Tipo de Perceptor';

    fields
    {
        field(70000; "Codigo"; Code[10])
        {
            Caption = 'Código';
            DataClassification = CustomerContent;
        }
        field(70001; "Descripcion"; Text[30])
        {
            Caption = 'Descripción';
            DataClassification = CustomerContent;
        }
        field(70002; "Requiere subclave"; Boolean)
        {
            Caption = 'Requiere subclave';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(Key1; "Codigo")
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Codigo", "Descripcion")
        {
        }
    }
}
