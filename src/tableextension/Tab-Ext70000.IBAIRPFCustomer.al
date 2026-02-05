tableextension 70000 "IBA.IRPF.Customer" extends Customer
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
            Description = 'IRPF';
            Caption = 'Clave de Percepción';
            TableRelation = "IBA.IRPF.Claves de Percepcion"."Codigo" WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo de Perceptor"));

            trigger OnValidate();
            begin
                //I - IRPF
                if ("IBA.IRPF.Clave de Percepcion" = '') or ("IBA.IRPF.Clave de Percepcion" <> xRec."IBA.IRPF.Clave de Percepcion") then "IBA.IRPF.Subclave percepcion" := '';
                if ("IBA.IRPF.Clave de Percepcion" <> xRec."IBA.IRPF.Clave de Percepcion") then
                    if ("IBA.IRPF.Clave de Percepcion" = '') then begin
                        "IBA.IRPF.Modo percep M111-180" := "IBA.IRPF.Modo percep M111-180"::" ";
                    end
                    else begin
                        CLEAR(ClavesPercep);
                        ClavesPercep.SETRANGE(ClavesPercep.Codigo, "IBA.IRPF.Clave de Percepcion");
                        ClavesPercep.SETRANGE(ClavesPercep."Cod. pais/region", "Country/Region Code");
                        if ClavesPercep.FINDFIRST then begin
                            "IBA.IRPF.Modo percep M111-180" := ClavesPercep."Modo de percepcion M111-180";
                            if not ClavesPercep."Alquiler venta" then ERROR(TXTIBER0001);
                        end;
                    end;
                //F - IRPF
            end;
        }
        field(70002; "IBA.IRPF.Subclave percepcion"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Subclave de percepción';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("IBA.IRPF.Tipo de Perceptor"), "Clave percepcion" = FIELD("IBA.IRPF.Clave de Percepcion"));
        }
        field(70003; "IBA.IRPF.Modo percep M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
    }
    var
        ClavesPercep: Record "IBA.IRPF.Claves de Percepcion";
        TXTIBER0001: Label 'Esta intentando asignar una clave que no es de alquiler';
}
