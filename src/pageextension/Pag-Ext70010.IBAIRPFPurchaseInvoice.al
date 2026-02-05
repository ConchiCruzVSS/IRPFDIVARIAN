pageextension 70010 "IBA.IRPF.Purchase Invoice" extends "Purchase Invoice"
{
    layout
    {
        addlast(content)
        {
            group("IBA.IRPF.IRPF")
            {
                Caption = 'IRPF';

                field("IBA.IRPF.Certif. no residente entregado"; Rec."IBA.IRPF.Cert. no res. entreg.")
                {
                    Visible = (Not Handled);
                    Enabled = (not Handled);
                    Editable = (not Handled);
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Fecha validez Cert. no resi."; Rec."IBA.IRPF.Fecha valid. Cer no r")
                {
                    Visible = (Not Handled);
                    Enabled = (not Handled);
                    Editable = (not Handled);
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Tipo perceptor"; Rec."IBA.IRPF.Tipo perceptor")
                {
                    Visible = (Not Handled);
                    Enabled = (not Handled);
                    Editable = (not Handled);
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Clave percepcion"; Rec."IBA.IRPF.Clave percepcion")
                {
                    Visible = (Not Handled);
                    Enabled = (not Handled);
                    Editable = (not Handled);
                    ApplicationArea = All;
                }
                field("IBA.IRPF.Subclave percepcion"; Rec."IBA.IRPF.Subclave percepcion")
                {
                    Visible = (Not Handled);
                    Enabled = (not Handled);
                    Editable = (not Handled);
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addlast(processing)
        {
            action("IBA.IRPF.Insertar lin. retencion")
            {
                Visible = (Not Handled);
                Enabled = (not Handled);
                ApplicationArea = All;
                Caption = 'Insertar lín. retención';
                Image = InsertAccount;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ClaveRet: Record "IBA.IRPF.Claves de Percepcion";
                    Proveedor: Record Vendor;
                    Cuenta: Record "G/L Account";
                begin
                    CLEAR(Proveedor);
                    Proveedor.GET(Rec."Pay-to Vendor No.");
                    if Proveedor."IBA.IRPF.No residente" then begin
                        ClaveRet.RESET;
                        ClaveRet.SETRANGE("Tipo de Perceptor", Rec."IBA.IRPF.Tipo perceptor");
                        ClaveRet.SETRANGE(Codigo, Rec."IBA.IRPF.Clave percepcion");
                        ClaveRet.SETRANGE("Cod. pais/region", Rec."Pay-to Country/Region Code");
                        if not (Rec."Due Date" < Rec."IBA.IRPF.Fecha valid. Cer no r") then
                            ClaveRet.SETRANGE("Certificado N.R. en vigor", false)
                        else
                            ClaveRet.SETRANGE("Certificado N.R. en vigor", true);
                        if ClaveRet.FINDFIRST then begin
                            ClaveRet.TESTFIELD("Cta. retencion");
                            CLEAR(Cuenta);
                            Cuenta.GET(ClaveRet."Cta. retencion");
                            if Cuenta."IBA.IRPF.Retencion compra" then begin
                                if CONFIRM(TxtIBER008, true) then
                                    CurrPage.PurchLines.PAGE."IBA.IRPF.CrearLinRetencion"
                                else
                                    ERROR(TxtIBER009);
                            end
                            else
                                ERROR(TxtIBER010);
                        end;
                    end
                    else
                        CurrPage.PurchLines.PAGE."IBA.IRPF.CrearLinRetencion";
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        "IBA.IRPF.OnBeforeShowFields"(Rec, Handled);
    end;

    trigger OnAfterGetRecord()
    begin
        "IBA.IRPF.OnBeforeShowFields"(Rec, Handled);
    end;

    var
        Handled: Boolean;
        TxtIBER008: Label 'Se va a registrar una factura "No Residente". Es necesario insertar lin. retención. ¨¿Desea continuar?';
        TxtIBER009: Label 'Inserción cancelada';
        TxtIBER010: Label 'El proveedor No es Residente, pero la cuenta configurada no es de retenci¢n';

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeShowFields"(var Rec: Record "Purchase Header";
    var p_Handled: Boolean)
    begin
    end;
}
