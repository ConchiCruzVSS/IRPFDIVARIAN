table 70005 "IBA.IRPF.Mov. retencion venta"
{
    Caption = 'Mov. retención venta';

    fields
    {
        field(70000; "No. mov."; Integer)
        {
            Caption = 'Nº mov.';
            DataClassification = CustomerContent;
        }
        field(70001; "No. cliente"; Code[20])
        {
            Caption = 'Nº cliente';
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(70002; "Descripcion"; Text[50])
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
            Caption = 'Base retencion';
            DataClassification = CustomerContent;
        }
        field(70009; "% retencion"; Decimal)
        {
            Caption = '% retención';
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
        field(70015; "Cta. retencion"; Text[20])
        {
            Caption = 'Cta. retención';
            DataClassification = CustomerContent;
        }
        field(70016; "Importe retencion (DL)"; Decimal)
        {
            Caption = 'Importe retención (DL)';
            DataClassification = CustomerContent;
        }
        field(70017; "C.P."; Code[20])
        {
            Caption = 'C.P.';
            DataClassification = CustomerContent;
        }
        field(70018; "Fecha exportacion"; Date)
        {
            Caption = 'Fecha exportación';
            DataClassification = CustomerContent;
        }
        field(70019; Exportado; Boolean)
        {
            Caption = 'Exportado';
            DataClassification = CustomerContent;
        }
        field(70020; "No. asiento"; Integer)
        {
            Caption = 'Nº asiento';
            DataClassification = CustomerContent;
            Description = 'Indica el nº asiento correspondiente al registro.';
        }
        field(70021; "No. archivo"; Code[20])
        {
            Caption = 'Nº archivo';
            DataClassification = CustomerContent;
            Description = 'Indica el nº archivo asociado al código origen';
        }
        field(70022; "Cod. origen"; Code[10])
        {
            Caption = 'Cód. origen';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Mov. retencion";
        }
        field(70023; "Base retencion (DL)"; Decimal)
        {
            Caption = 'Base retencion (DL)';
            DataClassification = CustomerContent;
        }
        field(70024; "Cod. divisa"; Code[10])
        {
            Caption = 'Cód. divisa';
            DataClassification = CustomerContent;
            TableRelation = Currency.Code;
        }
        field(70025; "Importe Factura (DL)"; Decimal)
        {
            Caption = 'Importe Factura (DL)';
            DataClassification = CustomerContent;
        }
        field(70026; "importe retencion contabilidad"; Decimal)
        {
            Caption = 'importe retencion contabilidad';
            DataClassification = CustomerContent;
        }
        field(70027; "Importe retencion (DL) cont"; Decimal)
        {
            Caption = 'Importe retencion (DL) cont';
            DataClassification = CustomerContent;
        }
        field(70028; "No residente"; Boolean)
        {
            Caption = 'No residente';
            DataClassification = CustomerContent;
            Description = 'Marca a utilizar para no incluir el mov. en la generación del 111 y 190.';
        }
        field(70029; "Cod. recurso"; Code[20])
        {
            Caption = 'Cód. recurso';
            DataClassification = CustomerContent;
            TableRelation = Resource;
        }
        field(70030; "Subclave percepcion"; Code[10])
        {
            Caption = 'Subclave percepción';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("Tipo de Perceptor"), "Clave percepcion" = FIELD("Clave de Percepcion"));
        }
        field(70031; "Seguridad social"; Decimal)
        {
            Caption = 'Seguridad social';
            DataClassification = CustomerContent;
        }
        field(70032; "Tipo persona"; Option)
        {
            Caption = 'Tipo persona';
            DataClassification = CustomerContent;
            OptionMembers = "Física","Jurídica";
        }
        field(70033; Dineraria; Boolean)
        {
            Caption = 'Dineraria';
            DataClassification = CustomerContent;
        }
        field(70034; "Modo de percepcion M111-180"; Option)
        {
            Caption = 'Modo de percepción M111-180';
            DataClassification = CustomerContent;
            OptionMembers = " ",Dinerarias,Especie;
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
        key(Key3; "No. cliente", "CIF/NIF")
        {
        }
        key(Key4; "Cod. origen", "No. archivo")
        {
        }
        key(Key5; "Fecha registro", "No. cliente", "Tipo de Perceptor", "Clave de Percepcion")
        {
            SumIndexFields = "Importe factura", "Importe Factura (DL)";
        }
        key(Key6; "Tipo de Perceptor", "Clave de Percepcion", "Descripcion")
        {
        }
        key(Key7; "Tipo de Perceptor", "Clave de Percepcion", "CIF/NIF")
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
