table 70004 "IBA.IRPF.Inmuebles proveedores"
{
    Caption = 'Inmuebles proveedores';
    LookupPageID = "IBA.IRPF.Inmuebles proveedor";

    fields
    {
        field(70000; "No. inmueble"; Code[10])
        {
            Caption = 'Nº inmueble"';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if Rec."No. inmueble" <> xRec."No. inmueble" then begin
                    PurchSetup.GET;
                    NoSeriesMgt.TestManual(PurchSetup."IBA.IRPF.No ser. inmueble prov");
                    "Nos. serie" := '';
                end;
            end;
        }
        field(70001; "Cod. proveedor"; Code[20])
        {
            Caption = 'Cód. proveedor';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }
        field(70002; "Fecha fin alquiler"; Date)
        {
            Caption = 'Fecha fin alquiler';
            DataClassification = CustomerContent;
        }
        field(70003; "Alquiler vigente"; Boolean)
        {
            Caption = 'Alquiler vigentes';
            DataClassification = CustomerContent;
        }
        field(70004; "Alias inmueble"; Code[50])
        {
            Caption = 'Alias inmueble';
            DataClassification = CustomerContent;
        }
        field(70005; "Situacion inmueble"; Option)
        {
            Caption = 'Situación inmueble';
            DataClassification = CustomerContent;
            OptionMembers = "1. Ref. Catastral inmueble situado en territorio español","2. Ref. Catastral inmueble situado en País Vasco o Navarra","3. Inmueble sin referencia catastral";

            trigger OnValidate();
            begin
                if Rec."Situacion inmueble" = 2 then Rec."Referencia catastral" := '';
            end;
        }
        field(70006; "Referencia catastral"; Code[20])
        {
            Caption = 'Referencia catastral';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if Rec."Situacion inmueble" = 2 then if Rec."Referencia catastral" <> '' then ERROR('Si Situación inmueble es 3. Inmueble sin referencia catastral no se puede especificar Referencia catastral');
            end;
        }
        field(70007; "Tipo de via"; Text[5])
        {
            Caption = 'Tipo de vía';
            DataClassification = CustomerContent;
        }
        field(70008; "Nombre via publica"; Text[50])
        {
            Caption = 'Nombre vía pública';
            DataClassification = CustomerContent;
        }
        field(70009; "Tipo de numeracion"; Text[3])
        {
            Caption = 'Tipo de numeración';
            DataClassification = CustomerContent;
        }
        field(70010; "Numero de casa"; Text[5])
        {
            Caption = 'Número de casa';
            DataClassification = CustomerContent;
        }
        field(70011; "Calificador del numero"; Code[3])
        {
            Caption = 'Calificador del número';
            DataClassification = CustomerContent;
        }
        field(70012; Bloque; Text[3])
        {
            Caption = 'Bloque';
            DataClassification = CustomerContent;
        }
        field(70013; Portal; Text[3])
        {
            Caption = 'Portal';
            DataClassification = CustomerContent;
        }
        field(70014; Escalera; Text[3])
        {
            Caption = 'Escalera';
            DataClassification = CustomerContent;
        }
        field(70015; "Planta o piso"; Text[3])
        {
            Caption = 'Planta o piso';
            DataClassification = CustomerContent;
        }
        field(70016; Puerta; Text[3])
        {
            Caption = 'Puerta';
            DataClassification = CustomerContent;
        }
        field(70017; Complemento; Text[40])
        {
            Caption = 'Complemento';
            DataClassification = CustomerContent;
        }
        field(70018; "Localidad o poblacion"; Text[30])
        {
            Caption = 'Localidad o población';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                PostCode.ValidateCity("Localidad o poblacion", "Cod. Postal", Provincia, "Cod. pais/region", (CurrFieldNo <> 0) and GUIALLOWED);
            end;
        }
        field(70019; Municipio; Text[30])
        {
            Caption = 'Municipio';
            DataClassification = CustomerContent;
        }
        field(70020; "Cod. Municipio"; Text[5])
        {
            Caption = 'Cod. Municipio';
            DataClassification = CustomerContent;
        }
        field(70021; Provincia; Text[30])
        {
            Caption = 'Provincia';
            DataClassification = CustomerContent;
        }
        field(70022; "Cod. Provincia"; Code[2])
        {
            Caption = 'Cod. Provincia';
            DataClassification = CustomerContent;
        }
        field(70023; "Cod. Postal"; Code[20])
        {
            Caption = 'Cod. Postal';
            DataClassification = CustomerContent;
            TableRelation = IF ("Cod. pais/region" = CONST('')) "Post Code"
            ELSE IF ("Cod. pais/region" = FILTER(<> '')) "Post Code" WHERE("Country/Region Code" = FIELD("Cod. pais/region"));

            trigger OnValidate();
            begin
                PostCode.ValidatePostCode("Localidad o poblacion", "Cod. Postal", Provincia, "Cod. pais/region", (CurrFieldNo <> 0) and GUIALLOWED);
                if CodPost.GET("Cod. Postal", "Localidad o poblacion") then "Cod. Provincia" := CodPost."County Code";
            end;
        }
        field(70024; "Nos. serie"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Nos. serie';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(70025; "Cod. pais/region"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cód. país/región';
            TableRelation = "Country/Region";
        }
    }
    keys
    {
        key(Key1; "No. inmueble", "Cod. proveedor")
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Alias inmueble", "Nombre via publica", "Cod. Postal")
        {
        }
    }
    trigger OnInsert();
    begin
        if "No. inmueble" = '' then begin
            PurchSetup.GET;
            PurchSetup.TESTFIELD("IBA.IRPF.No ser. inmueble prov");
            //NoSeriesMgt.InitSeries(PurchSetup."IBA.IRPF.No ser. inmueble prov", xRec."Nos. serie", 0D, "No. inmueble", "Nos. serie");
            "No. inmueble" := NoSeriesMgt.GetNextNo(PurchSetup."IBA.IRPF.No ser. inmueble prov", 0D, true);
        end;
    end;

    var
        PostCode: Record "Post Code";
        PurchSetup: Record "Purchases & Payables Setup";
        //NoSeriesMgt: Codeunit NoSeriesManagement; //warning cu25
        NoSeriesMgt: Codeunit "No. Series";
        CodPost: Record "Post Code";
}
