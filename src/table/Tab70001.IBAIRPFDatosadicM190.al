table 70001 "IBA.IRPF.Datos adic. M190"
{
    Caption = 'Datos adicionales Mod. 190';

    fields
    {
        field(70000; Tipo; Option)
        {
            Caption = 'Tipo';
            DataClassification = CustomerContent;
            OptionMembers = Recurso;
        }
        field(70001; "No."; Code[20])
        {
            Caption = 'Nº';
            DataClassification = CustomerContent;
            TableRelation = IF (Tipo = CONST(Recurso)) Resource."No.";
        }
        field(70002; "Anio de nacimiento"; Code[4])
        {
            Caption = 'Año de nacimiento';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Anio de nacimiento" <> '' then ControlClaves;
            end;
        }
        field(70003; "Situacion familiar"; Option)
        {
            Caption = 'Situación familiar';
            DataClassification = CustomerContent;
            OptionMembers = " ","1.Soltero","2.Casado","3.Distinta anteriores";

            trigger OnValidate();
            begin
                if "Situacion familiar" <> 2 then
                    "Nif del conyuge" := ''
                else
                    MESSAGE('Debe cumplimentar el Nif del cónyuge');
            end;
        }
        field(70004; "Nif del conyuge"; Code[9])
        {
            Caption = 'Nif del cónyuge';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Nif del conyuge" <> '' then if "Situacion familiar" <> 2 then ERROR(TxtIBER0003);
            end;
        }
        field(70005; Discapacidad; Option)
        {
            Caption = 'Discapacidad';
            DataClassification = CustomerContent;
            OptionMembers = " ","0. (<33%)","1. (>33y <65)","2. (>33 y < 65 + ayuda terceros)","3. (>65)";

            trigger OnValidate();
            begin
                if Discapacidad <> 0 then ControlClaves;
            end;
        }
        field(70006; "Contrato o relacion"; Option)
        {
            Caption = 'Contrato o relación';
            DataClassification = CustomerContent;
            OptionMembers = " ","1. (general)","2. (<1 año)","3. (relación laboral carácter dependiente)","4. (relación esporádica)";

            trigger OnValidate();
            begin
                Validado := false;
                if "Contrato o relacion" <> 0 then begin
                    if Recurso.GET("No.") then begin
                        if (Recurso."IBA.IRPF.Clave de Percepcion" = 'A') then begin
                            Validado := true;
                        end;
                    end;
                    if not Validado then ERROR(TxtIBER0002);
                end;
            end;
        }
        field(70007; "Mov geografica-aceptacion 2014"; Boolean)
        {
            Caption = 'Mov geográfica-aceptación 2014';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                Validado := false;
                if "Mov geografica-aceptacion 2014" then begin
                    if Recurso.GET("No.") then begin
                        if (Recurso."IBA.IRPF.Clave de Percepcion" = 'A') then begin
                            Validado := true;
                        end;
                    end;
                    if not Validado then ERROR(TxtIBER0002);
                end;
            end;
        }
        field(70008; "Movilidad geografica"; Boolean)
        {
            Caption = 'Movilidad geográfica';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                Validado := false;
                if "Movilidad geografica" then begin
                    if Recurso.GET("No.") then begin
                        if (Recurso."IBA.IRPF.Clave de Percepcion" = 'A') then begin
                            Validado := true;
                        end;
                    end;
                    if not Validado then ERROR(TxtIBER0002);
                end;
            end;
        }
        field(70009; "Reducciones aplicables"; Decimal)
        {
            Caption = 'Reducciones aplicables';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Reducciones aplicables" <> 0 then ControlClaves;
            end;
        }
        field(70010; "Pensiones compensatorias"; Decimal)
        {
            Caption = 'Pensiones compensatorias';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Pensiones compensatorias" <> 0 then ControlClaves;
            end;
        }
        field(70011; "Anualidades por alimentos"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Anualidades por alimentos" <> 0 then ControlClaves;
            end;
        }
        field(70012; "H.O.D. Menor 3 años total"; Code[1])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D. Menor 3 años total" <> '' then ControlClaves;
            end;
        }
        field(70013; "H.O.D. Menor 3 años por entero"; Code[1])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D. Menor 3 años por entero" <> '' then ControlClaves;
            end;
        }
        field(70014; "H.O.D. Resto total"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D. Resto total" <> '' then ControlClaves;
            end;
        }
        field(70015; "H.O.D. Resto por entero"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D. Resto por entero" <> '' then ControlClaves;
            end;
        }
        field(70016; "H.O.D.D. >= 33% <65% total"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D.D. >= 33% <65% total" <> '' then ControlClaves;
            end;
        }
        field(70017; "H.O.D.D. >= 33% <65% entero"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D.D. >= 33% <65% entero" <> '' then ControlClaves;
            end;
        }
        field(70018; "H.O.D.D. mov. reducida total"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D.D. mov. reducida total" <> '' then ControlClaves;
            end;
        }
        field(70019; "H.O.D.D. mov. reducida entero"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D.D. mov. reducida entero" <> '' then ControlClaves;
            end;
        }
        field(70020; "H.O.D.D. >= 65% total"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D.D. >= 65% total" <> '' then ControlClaves;
            end;
        }
        field(70021; "H.O.D.D. >= 65% entero"; Code[2])
        {
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "H.O.D.D. >= 65% entero" <> '' then ControlClaves;
            end;
        }
        field(70022; "Ascendientes<75 años No. total"; Code[1])
        {
            Caption = 'Ascendientes <75 años Nº total';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Ascendientes<75 años No. total" <> '' then ControlClaves;
            end;
        }
        field(70023; "Ascendientes <75 años Entero"; Code[1])
        {
            Caption = 'Ascendientes <75 años Entero';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Ascendientes <75 años Entero" <> '' then ControlClaves;
            end;
        }
        field(70024; "Ascendientes >75 años Total"; Code[1])
        {
            Caption = 'Ascendientes >75 años Total';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Ascendientes >75 años Total" <> '' then ControlClaves;
            end;
        }
        field(70025; "Ascendientes >75 años Entero"; Code[1])
        {
            Caption = 'Ascendientes >75 años Entero';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "Ascendientes >75 años Entero" <> '' then ControlClaves;
            end;
        }
        field(70026; "A.D. >= 33 y < 65 Total"; Code[1])
        {
            Caption = 'A.D. >= 33 y < 65 Total';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "A.D. >= 33 y < 65 Total" <> '' then ControlClaves;
            end;
        }
        field(70027; "A.D. >= 33 y > 65 Entero"; Code[1])
        {
            Caption = 'A.D. >= 33 y > 65 Entero';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "A.D. >= 33 y > 65 Entero" <> '' then ControlClaves;
            end;
        }
        field(70028; "A.D. mov. reducida Nº Total"; Code[1])
        {
            Caption = 'A.D. mov. reducida Nº Total';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "A.D. mov. reducida Nº Total" <> '' then ControlClaves;
            end;
        }
        field(70029; "A.D. mov. reducida Entero"; Code[1])
        {
            Caption = 'A.D. mov. reducida Entero';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "A.D. mov. reducida Entero" <> '' then ControlClaves;
            end;
        }
        field(70030; "A.D. >=65 Total"; Code[1])
        {
            Caption = 'A.D. >=65 Total';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "A.D. >=65 Total" <> '' then ControlClaves;
            end;
        }
        field(70031; "A.D. >= 65 Entero"; Code[1])
        {
            Caption = 'A.D. >= 65 Entero';
            DataClassification = CustomerContent;

            trigger OnValidate();
            begin
                if "A.D. >= 65 Entero" <> '' then ControlClaves;
            end;
        }
        field(70032; "Computo hijo 1"; Option)
        {
            Caption = 'Cómputo hijo 1';
            DataClassification = CustomerContent;
            OptionMembers = " ","1. Por entero"," 2. Por mitad";

            trigger OnValidate();
            begin
                if "Computo hijo 1" <> 0 then ControlClaves;
            end;
        }
        field(70033; "Computo hijo 2"; Option)
        {
            Caption = 'Cómputo hijo 2';
            DataClassification = CustomerContent;
            OptionMembers = " ","1. Por entero"," 2. Por mitad";

            trigger OnValidate();
            begin
                if "Computo hijo 2" <> 0 then ControlClaves;
            end;
        }
        field(70034; "Computo hijo 3"; Option)
        {
            Caption = 'Cómputo hijo 3';
            DataClassification = CustomerContent;
            OptionMembers = " ","1. Por entero"," 2. Por mitad";

            trigger OnValidate();
            begin
                if "Computo hijo 3" <> 0 then ControlClaves;
            end;
        }
        field(70035; "Comunica. prest. vivienda hab."; Option)
        {
            Caption = 'Comunica. prést. vivienda hab.';
            DataClassification = CustomerContent;
            OptionMembers = "0. No derecho a deducción"," 1. Derecho a deducción";

            trigger OnValidate();
            begin
                if "Comunica. prest. vivienda hab." <> 0 then ControlClaves;
            end;
        }
    }
    keys
    {
        key(Key1; Tipo, "No.")
        {
        }
    }
    fieldgroups
    {
    }
    var
        Recurso: Record Resource;
        Validado: Boolean;
        TxtIBER0001: Label 'Sólo para percepciones correspondientes a la clave A, B.01, B.02, B.04, C, E.01 y E.02';
        TxtIBER0002: Label 'Sólo para percepciones correspondientes a la clave A';
        TxtIBER0003: Label 'Sólo se puede especificar Nif del cónyuge si Situación familiar = 2.Casado';

    procedure ControlClaves();
    begin
        if Recurso.GET("No.") then begin
            if (Recurso."IBA.IRPF.Clave de Percepcion" = 'A') then begin
                Validado := true;
            end
            else if (Recurso."IBA.IRPF.Clave de Percepcion" = 'B') then begin
                if (Recurso."IBA.IRPF.Subclave percepcion" = '01') or (Recurso."IBA.IRPF.Subclave percepcion" = '02') or (Recurso."IBA.IRPF.Subclave percepcion" = '04') then Validado := true;
            end
            else if (Recurso."IBA.IRPF.Clave de Percepcion" = 'C') then begin
                Validado := true;
            end
            else if (Recurso."IBA.IRPF.Clave de Percepcion" = 'E') then begin
                if (Recurso."IBA.IRPF.Subclave percepcion" = '01') or (Recurso."IBA.IRPF.Subclave percepcion" = '02') then Validado := true;
            end;
        end;
        if not Validado then ERROR(TxtIBER0001);
    end;
}
