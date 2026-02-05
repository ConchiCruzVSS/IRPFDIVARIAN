tableextension 70019 "IBA.IRPF.Vendor" extends Vendor
{
    fields
    {
        //Unsupported feature: Change Numeric on ""Creditor No."(Field 170)". Please convert manually.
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
                //I - IRPF
                if ("IBA.IRPF.Clave de Percepcion" = '') or ("IBA.IRPF.Clave de Percepcion" <> xRec."IBA.IRPF.Clave de Percepcion") then "IBA.IRPF.Subclave percepcion" := '';
                if ("IBA.IRPF.Clave de Percepcion" <> xRec."IBA.IRPF.Clave de Percepcion") then
                    if ("IBA.IRPF.Clave de Percepcion" = '') then begin
                        "IBA.IRPF.Epigrafes modelo 111" := "IBA.IRPF.Epigrafes modelo 111"::" ";
                        "IBA.IRPF.Modo percep. M111-180" := "IBA.IRPF.Modo percep. M111-180"::" ";
                    end
                    else begin
                        CLEAR(ClavesPercep);
                        ClavesPercep.SETRANGE("Tipo de Perceptor", "IBA.IRPF.Tipo de Perceptor");
                        ClavesPercep.SETRANGE(ClavesPercep.Codigo, "IBA.IRPF.Clave de Percepcion");
                        ClavesPercep.SETRANGE(ClavesPercep."Cod. pais/region", "Country/Region Code");
                        if ClavesPercep.FINDFIRST then begin
                            "IBA.IRPF.Epigrafes modelo 111" := ClavesPercep."Epigrafes modelo 111";
                            "IBA.IRPF.Modo percep. M111-180" := ClavesPercep."Modo de percepcion M111-180";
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
        field(70003; "IBA.IRPF.No residente"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No residente';
            Description = 'IRPF';
        }
        field(70004; "IBA.IRPF.Certif. no res. entr."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Certif. no residente entregado';
            Description = 'IRPF';
        }
        field(70005; "IBA.IRPF.Fecha valid. Cr.no r."; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Fecha validez Cert. no residente';
            Description = 'IRPF';
        }
        field(70006; "IBA.IRPF.Entidad"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Entidad';
            Description = 'IRPF';
            OptionMembers = "Persona jurídica","Persona física";
        }
        field(70007; "IBA.IRPF.Epigrafes modelo 111"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Epígrafes Mod. 111';
            Description = 'IRPF';
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70008; "IBA.IRPF.Modo percep. M111-180"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Modo de percepción Mod. 111-180';
            Description = 'IRPF';
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70009; "IBA.IRPF.No. inmueble M180"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Nº inmueble Mod. 180';
            Description = 'IRPF';
            TableRelation = "IBA.IRPF.Inmuebles proveedores" WHERE("Cod. proveedor" = FIELD("No."));

            trigger OnValidate();
            begin
                if "IBA.IRPF.No. inmueble M180" <> '' then if InmProv.GET("IBA.IRPF.No. inmueble M180", "No.") then if not InmProv."Alquiler vigente" then if not CONFIRM('Va a proponer en la línea de la factura de compra inmuebles sin alquiler vigente, ¿desea continuar?') then "IBA.IRPF.No. inmueble M180" := '';
            end;
        }
        field(70010; "IBA.IRPF.Ceuta o Melilla"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ceuta o Melilla';
            Description = 'IRPF';
            OptionMembers = " ","Ceuta y Melilla","La Palma";
        }
    }
    var
        ClavesPercep: Record "IBA.IRPF.Claves de Percepcion";
        InmProv: Record "IBA.IRPF.Inmuebles proveedores";
}
