tableextension 70002 "IBA.IRPF.General Ledger Setup" extends "General Ledger Setup"
{
    fields
    {
        field(70000; "IBA.IRPF.Tipo perceptor liq"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Tipo perceptor liq.';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Tipo de Perceptor"."Codigo";
        }
        field(70001; "IBA.IRPF.Clave percepcion liq"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Clave percepción liq.';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Claves de Percepcion"."Codigo";
        }
    }
}
