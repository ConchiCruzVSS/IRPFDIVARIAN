table 70006 "IBA.IRPF.Mov. retencion"
{
    Caption = 'Mov. retención IRPF';

    fields
    {
        field(70000; "No. mov."; Integer)
        {
            Caption = 'Nº mov.';
            DataClassification = CustomerContent;
        }
        field(70001; "No. proveedor"; Code[20])
        {
            Caption = 'Nº proveedor';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }
        field(70002; Descripcion; Text[50])
        {
            Caption = 'Descripción';
            DataClassification = CustomerContent;
        }
        field(70003; "CIF/NIF"; Text[20])
        {
            Caption = 'CIF/NIF';
            DataClassification = CustomerContent;
        }
        field(70004; "Fecha emision documento"; Date)
        {
            Caption = 'Fecha emisión documento';
            DataClassification = CustomerContent;
        }
        field(70005; "Fecha registro"; Date)
        {
            Caption = 'Fecha registro';
            DataClassification = CustomerContent;
        }
        field(70006; "No. documento"; Code[20])
        {
            Caption = 'Nº documento';
            DataClassification = CustomerContent;
        }
        field(70007; "Importe factura"; Decimal)
        {
            Caption = 'Importe factura';
            DataClassification = CustomerContent;
        }
        field(70008; "Base retencion"; Decimal)
        {
            Caption = 'Base retención';
            DataClassification = CustomerContent;
        }
        field(70009; "% retencion"; Decimal)
        {
            Caption = '% Retención';
            DataClassification = CustomerContent;
        }
        field(70010; "Tipo de Perceptor"; Code[10])
        {
            Caption = 'Tipo de Perceptor';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Tipo de Perceptor"."Codigo";
        }
        field(70011; "Clave de Percepcion"; Code[10])
        {
            Caption = 'Clave de Percepción';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Claves de Percepcion"."Codigo" WHERE("Tipo de Perceptor" = FIELD("Tipo de Perceptor"));
        }
        field(70012; "Importe retencion"; Decimal)
        {
            Caption = 'Importe retención';
            DataClassification = CustomerContent;
        }
        field(70013; "Cta. retencion"; Text[20])
        {
            Caption = 'Cta. retención';
            DataClassification = CustomerContent;
        }
        field(70014; "Importe retencion (DL)"; Decimal)
        {
            Caption = 'Importe retención (DL)';
            DataClassification = CustomerContent;
        }
        field(70015; "C.P."; Code[20])
        {
            Caption = 'C.P.';
            DataClassification = CustomerContent;
        }
        field(70016; "Fecha exportacion"; Date)
        {
            Caption = 'Fecha exportación';
            DataClassification = CustomerContent;
        }
        field(70017; Exportado; Boolean)
        {
            Caption = 'Exportado';
            DataClassification = CustomerContent;
        }
        field(70018; "No. asiento"; Integer)
        {
            Caption = 'Nº asiento';
            DataClassification = CustomerContent;
            Description = 'Indica el nº asiento correspondiente al registro.';
        }
        field(70019; "No. archivo"; Code[20])
        {
            Caption = 'Nº archivo';
            DataClassification = CustomerContent;
            Description = 'Indica el nº archivo asociado al código origen';
        }
        field(70020; "Cod. origen"; Code[10])
        {
            Caption = 'Cód. origen';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Mov. retencion";
        }
        field(70021; "Base retencion (DL)"; Decimal)
        {
            Caption = 'Base retencion (DL)';
            DataClassification = CustomerContent;
        }
        field(70022; "Cod. divisa"; Code[10])
        {
            Caption = 'Cód. divisa';
            DataClassification = CustomerContent;
            TableRelation = Currency.Code;
        }
        field(70023; "Importe Factura (DL)"; Decimal)
        {
            Caption = 'Importe Factura (DL)';
            DataClassification = CustomerContent;
        }
        field(70024; "importe retencion contabilidad"; Decimal)
        {
            Caption = 'importe retención contabilidad';
            DataClassification = CustomerContent;
        }
        field(70025; "Importe retencion (DL) cont"; Decimal)
        {
            Caption = 'Importe retención (DL) cont';
            DataClassification = CustomerContent;
        }
        field(70026; "No residente"; Boolean)
        {
            Caption = 'No residente';
            DataClassification = CustomerContent;
            Description = 'Marca a utilizar para no incluir el mov. en la generación del 111 y 190.';
        }
        field(70027; "Cod. recurso"; Code[20])
        {
            Caption = 'Cód. recurso';
            DataClassification = CustomerContent;
            TableRelation = Resource;
        }
        field(70028; "Subclave percepcion"; Code[10])
        {
            Caption = 'Subclave percepción';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("Tipo de Perceptor"), "Clave percepcion" = FIELD("Clave de Percepcion"));
        }
        field(70029; "Seguridad social"; Decimal)
        {
            Caption = 'Seguridad social';
            DataClassification = CustomerContent;
        }
        field(70030; "Tipo persona"; Option)
        {
            Caption = 'Tipo persona';
            DataClassification = CustomerContent;
            OptionMembers = "Física","Jurídica";
        }
        field(70031; Dineraria; Boolean)
        {
            Caption = 'Dineraria';
            DataClassification = CustomerContent;
        }
        field(70032; "Epigrafes modelo 111"; Option)
        {
            Caption = 'Epígrafes modelo 111';
            DataClassification = CustomerContent;
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70033; "Modo de percepcion M111-180"; Option)
        {
            Caption = 'Modo de percepción M111-180';
            DataClassification = CustomerContent;
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70034; "Tipo movimiento"; Option)
        {
            Caption = 'Tipo movimiento';
            DataClassification = CustomerContent;
            OptionMembers = Proveedor,Recurso;
        }
        field(70035; "No. inmueble proveedor"; Code[10])
        {
            Caption = 'Nº inmueble proveedor';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Inmuebles proveedores";
        }
    }
    keys
    {
        key(Key1; "No. mov.")
        {
        }
        key(Key2; "No. documento", "Fecha registro")
        {
        }
        key(Key3; "No. proveedor", "CIF/NIF")
        {
        }
        key(Key4; "Cod. origen", "No. archivo")
        {
        }
        key(Key5; "Fecha registro", "No. proveedor", "Tipo de Perceptor", "Clave de Percepcion")
        {
            SumIndexFields = "Importe factura", "Importe Factura (DL)";
        }
        key(Key6; "Tipo de Perceptor", "Clave de Percepcion", "Descripcion")
        {
        }
        key(Key7; "Tipo de Perceptor", "Clave de Percepcion", "CIF/NIF")
        {
        }
        key(Key8; "CIF/NIF", "Modo de percepcion M111-180", "Epigrafes modelo 111")
        {
        }
        key(Key9; "Tipo de Perceptor", "Clave de Percepcion", "CIF/NIF", "Modo de percepcion M111-180", "No. inmueble proveedor")
        {
        }
    }
    fieldgroups
    {
    }
    procedure Navigate();
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc("Fecha registro", "No. documento");
        NavigateForm.RUN;
    end;
}
