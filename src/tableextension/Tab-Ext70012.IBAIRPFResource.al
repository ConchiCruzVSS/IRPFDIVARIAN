tableextension 70012 "IBA.IRPF.Resource" extends Resource
{
    fields
    {
        field(70000; "IBA.IRPF.Tipo de Perceptor"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Tipo de Perceptor';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Tipo de Perceptor"."Codigo";
        }
        field(70001; "IBA.IRPF.Clave de Percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Clave de Percepción';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Claves de Percepcion"."Codigo" WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo de Perceptor"));

            trigger OnValidate();
            begin
                if ("IBA.IRPF.Clave de Percepcion" = '') or ("IBA.IRPF.Clave de Percepcion" <> xRec."IBA.IRPF.Clave de Percepcion") then "IBA.IRPF.Subclave percepcion" := '';
                if ("IBA.IRPF.Clave de Percepcion" <> xRec."IBA.IRPF.Clave de Percepcion") then
                    if Datos190.GET(Datos190.Tipo::Recurso, "No.") then begin
                        Datos190."Anio de nacimiento" := '';
                        Datos190."Situacion familiar" := Datos190."Situacion familiar"::" ";
                        Datos190.Discapacidad := Datos190.Discapacidad::" ";
                        Datos190."Contrato o relacion" := Datos190."Contrato o relacion"::" ";
                        Datos190.MODIFY;
                        MESSAGE(TxtIBER0001);
                    end;
                if ("IBA.IRPF.Clave de Percepcion" = '') then begin
                    "IBA.IRPF.Modo perc. M111-180" := "IBA.IRPF.Modo perc. M111-180"::" ";
                end
                else begin
                    CLEAR(ClavesPercep);
                    ClavesPercep.SETRANGE(ClavesPercep.Codigo, "IBA.IRPF.Clave de Percepcion");
                    ClavesPercep.SETRANGE(ClavesPercep."Cod. pais/region", "Country/Region Code");
                    if ClavesPercep.FINDFIRST then begin
                        "IBA.IRPF.Modo perc. M111-180" := ClavesPercep."Modo de percepcion M111-180";
                    end;
                end;
            end;
        }
        field(70002; "IBA.IRPF.Subclave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Subclave de percepción';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo de Perceptor"), "Clave percepcion" = FIELD("IBA.IRPF.Clave de Percepcion"));

            trigger OnValidate();
            begin
                if "IBA.IRPF.Subclave percepcion" <> xRec."IBA.IRPF.Subclave percepcion" then begin
                    if Datos190.GET(Datos190.Tipo::Recurso, "No.") then begin
                        Datos190."Anio de nacimiento" := '';
                        Datos190."Situacion familiar" := Datos190."Situacion familiar"::" ";
                        Datos190.Discapacidad := Datos190.Discapacidad::" ";
                        Datos190.MODIFY;
                        MESSAGE(TxtIBER0001);
                    end;
                end;
            end;
        }
        field(70003; "IBA.IRPF.Modo perc. M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70004; "IBA.IRPF.% Retencion recursos"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = '% Retención recursos';
            Description = 'IRPF';
        }
        field(70005; "IBA.IRPF.No residente"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No residente';
            Description = 'IRPF';
        }
        field(70006; "IBA.IRPF.Epigrafes modelo 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Epígrafes modelo 111';
            Description = 'IRPF';
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70007; "IBA.IRPF.CIF NIF"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'CIF/NIF';
            Description = 'IRPF';

            trigger OnValidate();
            var
                VATRegNoFormat: Record "VAT Registration No. Format";
            begin
            end;
        }
    }
    var
        ClavesPercep: Record "IBA.IRPF.Claves de Percepcion";
        Datos190: Record "IBA.IRPF.Datos adic. M190";
        TxtIBER0001: Label 'Al modificar este campo, se ha eliminado la información de campos dependientes de éste en la tabla de Datos adicionales 190. Por favor, si procede complételos atendiendo a este cambio.';
}
