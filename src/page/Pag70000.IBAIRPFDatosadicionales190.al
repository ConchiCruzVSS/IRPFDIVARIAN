page 70000 "IBA.IRPF.Datos adicionales 190"
{
    Caption = 'Datos adicionales 190';
    SourceTable = "IBA.IRPF.Datos adic. M190";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Anio de nacimiento"; Rec."Anio de nacimiento")
                {
                    ApplicationArea = All;
                }
                field("Situacion familiar"; Rec."Situacion familiar")
                {
                    ApplicationArea = All;
                }
                field("Nif del conyuge"; Rec."Nif del conyuge")
                {
                    ApplicationArea = All;
                }
                field(Discapacidad; Rec.Discapacidad)
                {
                    ApplicationArea = All;
                }
                field("Contrato o relacion"; Rec."Contrato o relacion")
                {
                    ApplicationArea = All;
                }
                field("Mov geografica-aceptacion 2014"; Rec."Mov geografica-aceptacion 2014")
                {
                    ApplicationArea = All;
                }
                field("Movilidad geografica"; Rec."Movilidad geografica")
                {
                    ApplicationArea = All;
                }
                field("Reducciones aplicables"; Rec."Reducciones aplicables")
                {
                    ApplicationArea = All;
                }
                field("Pensiones compensatorias"; Rec."Pensiones compensatorias")
                {
                    ApplicationArea = All;
                }
                field("Anualidades por alimentos"; Rec."Anualidades por alimentos")
                {
                    ApplicationArea = All;
                }
                field("Comunica. prest. vivienda hab."; Rec."Comunica. prest. vivienda hab.")
                {
                    ApplicationArea = All;
                }
            }
            group("HIJOS Y OTROS DESCENDIENTES")
            {
                Caption = 'Hijos y otros descendientes';

                field("H.O.D. Menor 3 años total"; Rec."H.O.D. Menor 3 años total")
                {
                    ApplicationArea = All;
                }
                field("H.O.D. Menor 3 años por entero"; Rec."H.O.D. Menor 3 años por entero")
                {
                    ApplicationArea = All;
                }
                field("H.O.D. Resto total"; Rec."H.O.D. Resto total")
                {
                    ApplicationArea = All;
                }
                field("H.O.D. Resto por entero"; Rec."H.O.D. Resto por entero")
                {
                    ApplicationArea = All;
                }
            }
            group("HIJOS Y OTROS DESCENDIENTES CON DISCAPACIDAD")
            {
                Caption = 'Hijos y otros descendientes con discapacidad';

                field("H.O.D.D. >= 33% <65% total"; Rec."H.O.D.D. >= 33% <65% total")
                {
                    ApplicationArea = All;
                }
                field("H.O.D.D. >= 33% <65% entero"; Rec."H.O.D.D. >= 33% <65% entero")
                {
                    ApplicationArea = All;
                }
                field("H.O.D.D. mov. reducida total"; Rec."H.O.D.D. mov. reducida total")
                {
                    ApplicationArea = All;
                }
                field("H.O.D.D. mov. reducida entero"; Rec."H.O.D.D. mov. reducida entero")
                {
                    ApplicationArea = All;
                }
                field("H.O.D.D. >= 65% total"; Rec."H.O.D.D. >= 65% total")
                {
                    ApplicationArea = All;
                }
                field("H.O.D.D. >= 65% entero"; Rec."H.O.D.D. >= 65% entero")
                {
                    ApplicationArea = All;
                }
            }
            group(ASCENDIENTES)
            {
                Caption = 'Ascendientes';

                field("Ascendientes<75 años No. total"; Rec."Ascendientes<75 años No. total")
                {
                    ApplicationArea = All;
                }
                field("Ascendientes <75 años Entero"; Rec."Ascendientes <75 años Entero")
                {
                    ApplicationArea = All;
                }
                field("Ascendientes >75 años Total"; Rec."Ascendientes >75 años Total")
                {
                    ApplicationArea = All;
                }
                field("Ascendientes >75 años Entero"; Rec."Ascendientes >75 años Entero")
                {
                    ApplicationArea = All;
                }
            }
            group("ASCENDIENTES CON DISCAPACIDAD")
            {
                Caption = 'Ascendientes con discapacidad';

                field("A.D. >= 33 y < 65 Total"; Rec."A.D. >= 33 y < 65 Total")
                {
                    ApplicationArea = All;
                }
                field("A.D. >= 33 y > 65 Entero"; Rec."A.D. >= 33 y > 65 Entero")
                {
                    ApplicationArea = All;
                }
                field("A.D. mov. reducida Nº Total"; Rec."A.D. mov. reducida Nº Total")
                {
                    ApplicationArea = All;
                }
                field("A.D. mov. reducida Entero"; Rec."A.D. mov. reducida Entero")
                {
                    ApplicationArea = All;
                }
                field("A.D. >=65 Total"; Rec."A.D. >=65 Total")
                {
                    ApplicationArea = All;
                }
                field("A.D. >= 65 Entero"; Rec."A.D. >= 65 Entero")
                {
                    ApplicationArea = All;
                }
            }
            group("COMPUTO DE LOS 3 PRIMEROS HIJOS")
            {
                Caption = 'Computo de los 3 primeros hijos';

                field("Computo hijo 1"; Rec."Computo hijo 1")
                {
                    ApplicationArea = All;
                }
                field("Cómputo hijo 2"; Rec."Computo hijo 2")
                {
                    ApplicationArea = All;
                }
                field("Cómputo hijo 3"; Rec."Computo hijo 3")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
    }
}
