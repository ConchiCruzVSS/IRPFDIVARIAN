page 70002 "IBA.IRPF.Inmuebles proveedor"
{
    Caption = 'Inmuebles proveedor';
    PageType = List;
    SourceTable = "IBA.IRPF.Inmuebles proveedores";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Cod. proveedor"; Rec."Cod. proveedor")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("No. inmueble"; Rec."No. inmueble")
                {
                    ApplicationArea = All;
                }
                field("Fecha fin alquiler"; Rec."Fecha fin alquiler")
                {
                    ApplicationArea = All;
                }
                field("Alias inmueble"; Rec."Alias inmueble")
                {
                    ApplicationArea = All;
                }
                field("Referencia catastral"; Rec."Referencia catastral")
                {
                    ApplicationArea = All;
                }
                field("Tipo de via"; Rec."Tipo de via")
                {
                    ApplicationArea = All;
                }
                field("Nombre via publica"; Rec."Nombre via publica")
                {
                    ApplicationArea = All;
                }
                field("Tipo de numeracion"; Rec."Tipo de numeracion")
                {
                    ApplicationArea = All;
                }
                field("Número de casa"; Rec."Numero de casa")
                {
                    ApplicationArea = All;
                }
                field("Calificador del numero"; Rec."Calificador del numero")
                {
                    ApplicationArea = All;
                }
                field(Bloque; Rec.Bloque)
                {
                    ApplicationArea = All;
                }
                field(Portal; Rec.Portal)
                {
                    ApplicationArea = All;
                }
                field(Escalera; Rec.Escalera)
                {
                    ApplicationArea = All;
                }
                field("Planta o piso"; Rec."Planta o piso")
                {
                    ApplicationArea = All;
                }
                field(Puerta; Rec.Puerta)
                {
                    ApplicationArea = All;
                }
                field(Complemento; Rec.Complemento)
                {
                    ApplicationArea = All;
                }
                field("Cód. país/región"; Rec."Cod. pais/region")
                {
                    ApplicationArea = All;
                }
                field("Cod. Postal"; Rec."Cod. Postal")
                {
                    ApplicationArea = All;
                }
                field("Localidad o población"; Rec."Localidad o poblacion")
                {
                    ApplicationArea = All;
                }
                field("Cod. Municipio"; Rec."Cod. Municipio")
                {
                    ApplicationArea = All;
                }
                field(Municipio; Rec.Municipio)
                {
                    ApplicationArea = All;
                }
                field("Cod. Provincia"; Rec."Cod. Provincia")
                {
                    ApplicationArea = All;
                }
                field(Provincia; Rec.Provincia)
                {
                    ApplicationArea = All;
                }
                field("Situacion inmueble"; Rec."Situacion inmueble")
                {
                    ApplicationArea = All;
                }
                field("Alquiler vigente"; Rec."Alquiler vigente")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1100234028; Links)
            {
                ApplicationArea = All;
            }
            /*systempart(Control1100234029;Outlook)
                  {
                  }*/
            systempart(Control1100234030; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control1100234031; MyNotes)
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
    }
}
