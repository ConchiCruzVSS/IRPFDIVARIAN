table 70002 "IBA.IRPF.Declaracion 115"
{
    Caption = 'Declaración 115';

    fields
    {
        field(70000; Ejercicio; Integer)
        {
            Caption = 'Ejercicio';
            DataClassification = CustomerContent;
        }
        field(70001; "Cod. proveedor"; Code[20])
        {
            Caption = 'Cód. proveedor';
            DataClassification = CustomerContent;

            trigger OnLookup();
            begin
                if "Tipo movimiento" = "Tipo movimiento"::Proveedor then begin
                    CLEAR(ListaProv);
                    ListaProv.LOOKUPMODE := true;
                    if ListaProv.RUNMODAL = ACTION::LookupOK then begin
                        ListaProv.GETRECORD(Proveed);
                        VALIDATE("Cod. proveedor", Proveed."No.");
                    end;
                end
                else if "Tipo movimiento" = "Tipo movimiento"::Recurso then begin
                    CLEAR(ListaRec);
                    ListaRec.LOOKUPMODE := true;
                    if ListaRec.RUNMODAL = ACTION::LookupOK then begin
                        ListaRec.GETRECORD(Recur);
                        VALIDATE("Cod. proveedor", Recur."No.");
                    end;
                end;
            end;
        }
        field(70002; "NIF Retenedor"; Code[20])
        {
            Caption = 'NIF Retenedor';
            DataClassification = CustomerContent;
        }
        field(70003; "NIF Perceptor"; Code[20])
        {
            Caption = 'NIF Perceptor';
            DataClassification = CustomerContent;
        }
        field(70004; "NIF Representante legal"; Code[10])
        {
            Caption = 'NIF Representante legal';
            DataClassification = CustomerContent;
        }
        field(70005; "Apellidos y nombre"; Code[40])
        {
            Caption = 'Apellidos y nombre';
            DataClassification = CustomerContent;
        }
        field(70006; Provincia; Text[30])
        {
            Caption = 'Provincia';
            DataClassification = CustomerContent;
        }
        field(70007; "Clave percepcion"; Code[10])
        {
            Caption = 'Clave percepción';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Claves de Percepcion"."Codigo" WHERE("Tipo de Perceptor" = FIELD("Tipo perceptor"));
        }
        field(70008; Subclave; Text[10])
        {
            Caption = 'Subclave';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Subclaves Percepcion".Codigo WHERE("Tipo de Perceptor" = FIELD("Tipo perceptor"), "Clave percepcion" = FIELD("Clave percepcion"));
        }
        field(70009; "Percepcion integra"; Decimal)
        {
            Caption = 'Percepción íntegra';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                CalculoRetencion;
            end;
        }
        field(70010; "Retenciones practicadas"; Decimal)
        {
            Caption = 'Retenciones practicadas';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                CalculoRetencion;
            end;
        }
        field(70011; "Ceuta o Melilla"; Boolean)
        {
            Caption = 'Ceuta o Melilla';
            DataClassification = CustomerContent;
        }
        field(70012; "Tipo perceptor"; Code[10])
        {
            Caption = 'Tipo perceptor';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Tipo de Perceptor";
        }
        field(70013; "Cod. provincia"; Code[2])
        {
            Caption = 'Cód. provincia';
            DataClassification = CustomerContent;
        }
        field(70014; "Importe percepcion dec"; Decimal)
        {
            Caption = 'Importe percepción dec';
            CalcFormula = Sum("IBA.IRPF.Declaracion 190"."Percepcion integra" WHERE(Ejercicio = FIELD(Ejercicio)));
            FieldClass = FlowField;
        }
        field(70015; "Importe retencion dec"; Decimal)
        {
            Caption = 'Importe retención dec';
            CalcFormula = Sum("IBA.IRPF.Declaracion 190"."Retenciones practicadas" WHERE(Ejercicio = FIELD(Ejercicio)));
            FieldClass = FlowField;
        }
        field(70016; Signo; Text[1])
        {
            Caption = 'Signo';
            DataClassification = CustomerContent;
        }
        field(70017; "Fecha presentacion"; Date)
        {
            Caption = 'Fecha presentación';
            DataClassification = CustomerContent;
        }
        field(70018; "Seguridad social"; Decimal)
        {
            Caption = 'Seguridad social';
            DataClassification = CustomerContent;
        }
        field(70019; "% Retencion"; Decimal)
        {
            Caption = '% Retención';
            DataClassification = CustomerContent;
        }
        field(70020; "Fecha devengo"; Date)
        {
            Caption = 'Fecha devengo';
            DataClassification = CustomerContent;
        }
        field(70021; "No residente"; Boolean)
        {
            Caption = 'No residente';
            DataClassification = CustomerContent;
        }
        field(70022; "No. linea"; Integer)
        {
            Caption = 'No. linea';
            DataClassification = CustomerContent;
        }
        field(70023; "% Retencion recursos"; Decimal)
        {
            Caption = '% Retención recursos';
            DataClassification = CustomerContent;
        }
        field(70024; "Epigrafes modelo 111"; Option)
        {
            Caption = 'Epígrafes modelo 111';
            DataClassification = CustomerContent;
            OptionMembers = " ","Rendimientos del trabajo","Rendimientos AE","Premios juegos","Ganancias patrimoniales","Contraprestaciones drchos. imagen";
        }
        field(70025; "Modo de percepcion M111-180"; Option)
        {
            Caption = 'Modo de percepcion M111-180';
            DataClassification = CustomerContent;
            OptionMembers = " ",Dinerarias,Especie;
        }
        field(70026; "Tipo movimiento"; Option)
        {
            Caption = 'Tipo movimiento';
            DataClassification = CustomerContent;
            OptionMembers = Proveedor,Recurso;
        }
        field(70027; "No. inmueble"; Code[10])
        {
            Caption = 'Nº inmueble';
            DataClassification = CustomerContent;
            TableRelation = "IBA.IRPF.Inmuebles proveedores"."No. inmueble" WHERE("Cod. proveedor" = FIELD("Cod. proveedor"), "Alquiler vigente" = CONST(true));
        }
    }
    keys
    {
        key(Key1; "NIF Perceptor", Ejercicio, "Cod. proveedor", "Clave percepcion", "Tipo perceptor", "Epigrafes modelo 111", "Modo de percepcion M111-180", "Tipo movimiento", "No. linea")
        {
        }
        key(Key2; Ejercicio, "NIF Perceptor")
        {
            SumIndexFields = "Percepcion integra", "Retenciones practicadas";
        }
        key(Key3; "NIF Perceptor", Ejercicio, "Clave percepcion", Subclave, "Modo de percepcion M111-180")
        {
            SumIndexFields = "Percepcion integra", "Retenciones practicadas";
        }
    }
    fieldgroups
    {
    }
    var
        "// var INC-2015-10-46478": Integer;
        ListaProv: Page "Vendor List";
        ListaRec: Page "Resource List";
        Proveed: Record Vendor;
        Recur: Record Resource;
        w_recRec: Record Resource;

    procedure QuitarAcentos(texto: Text): Text;
    begin
        exit(CONVERTSTR(texto, 'áéíóúäëïöüÁÉÍÓÚÄËÏÖÜ,ªº', 'aeiouaeiouAEIOUAEIOU ..'));
    end;

    procedure CalculoRetencion();
    begin
        if "Percepcion integra" <> 0 then
            "% Retencion" := ("Retenciones practicadas" / "Percepcion integra") * 100
        else
            "% Retencion" := 0;
    end;
}
