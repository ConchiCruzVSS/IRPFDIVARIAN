tableextension 70006 "IBA.IRPF.Purch. Cr. Memo Line" extends "Purch. Cr. Memo Line"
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
        field(70003; "IBA.IRPF.Sujeto"; Boolean)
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
        }
        field(70005; "IBA.IRPF.Epigrafes modelo 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Epígrafes modelo 111';
            Description = 'IRPF';
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70006; "IBA.IRPF.Modo perc. M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70007; "IBA.IRPF.No inmueble M180"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Nº inmueble Mod. 180';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Inmuebles proveedores";
        }
    }
}
