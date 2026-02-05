table 70000 "IBA.IRPF.Claves de Percepcion"
{
    Caption = 'Claves de percepción';

    fields
    {
        field(70000; "Tipo de Perceptor"; Code[10])
        {
            Caption = 'Tipo Perceptor';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Tipo de Perceptor".Codigo;
        }
        field(70001; Codigo; Code[10])
        {
            Caption = 'Codigo';
            DataClassification = CustomerContent;
        }
        field(70002; Descripcion; Text[30])
        {
            Caption = 'Descripción';
            DataClassification = CustomerContent;
        }
        field(70003; "% Retencion"; Decimal)
        {
            Caption = '% Retención';
            DataClassification = CustomerContent;
        }
        field(70004; "Cta. retencion"; Text[20])
        {
            Caption = 'Cta. retencion';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account"."No.";
        }
        field(70005; "Cod. pais/region"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cód. país/región';
            TableRelation = "Country/Region";
        }
        field(70006; "Certificado N.R. en vigor"; Boolean)
        {
            Caption = 'Certificado N.R. en vigor';
            DataClassification = CustomerContent;
        }
        field(70007; "Epigrafes modelo 111"; Option)
        {
            Caption = 'Epigrafes modelo 111';
            DataClassification = CustomerContent;
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70008; "Modo de percepcion M111-180"; Option)
        {
            Caption = 'Modo de percepcion M111-180';
            DataClassification = CustomerContent;
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70009; "N inmueble ob. fra. Com. M180"; Boolean)
        {
            Caption = 'Nº inmueble ob. fra. Com. M180';
            DataClassification = CustomerContent;
        }
        field(70010; "Obliga. tipo Dineraria/Especie"; Boolean)
        {
            Caption = 'Obliga. tipo Dineraria/Especie';
            DataClassification = CustomerContent;
        }
        field(70011; "Alquiler venta"; Boolean)
        {
            Caption = 'Alquiler venta';
            DataClassification = CustomerContent;
        }
        field(70012; "Cta. retencion facturas venta"; Text[20])
        {
            Caption = 'Cta. retención facturas venta';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account"."No.";
        }
        field(70013; "% Retencion venta"; Decimal)
        {
            Caption = '% Retención venta';
            DataClassification = CustomerContent;
        }
        field(70014; "Obliga. rellenar Seg. Social"; Boolean)
        {
            Caption = 'Obliga. rellenar Seg. Social';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(key1; "Tipo de Perceptor", "Codigo")
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Tipo de Perceptor", "Codigo", "Descripcion", "Cta. retencion", "Cta. retencion facturas venta")
        {
        }
    }
}
