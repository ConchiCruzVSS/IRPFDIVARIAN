report 70012 "Declaración periodica ret IRPF"
{
    ApplicationArea = All;
    Caption = 'Declaración periodica ret IRPF';
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = './src/Report/RDLC/IBA.DeclaracinperiodicaretIRPF.rdl';
    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            DataItemTableView = sorting("Posting Date", "G/L Account No.", "Dimension Set ID"); //where("Document Type" = filter(Invoice | "Credit Memo"));
            //RequestFilterFields = "Posting Date";


            column(TituloLbl; TituloLbl)
            {
            }
            column(NoCuentaLbl; NoCuentaLbl)
            {
            }
            column(ProveedorLbl; ProveedorLbl)
            {
            }
            column(NombreProveedorLbl; NombreProveedorLbl)
            {
            }
            column(CIFNIFLbl; CIFNIFLbl)
            {
            }
            column(TipoDocumentoLbl; TipoDocumentoLbl)
            {
            }
            column(NoDocumentoLbl; NoDocumentoLbl)
            {
            }
            column(FechaEmisionLbl; FechaEmisionLbl)
            {
            }
            column(FechaRegistroLbl; FechaRegistroLbl)
            {
            }
            column(BaseRetencionLbl; BaseRetencionLbl)
            {
            }
            column(PorcRetencionLbl; PorcRetencionLbl)
            {
            }
            column(ImporteLbl; ImporteLbl)
            {
            }
            column(GLAccountNo; "G/L Account No.")
            {
            }
            column(NoProveedor; NoProveedor)
            {
            }
            column(NombreProveedor; NombreProveedor)
            {
            }
            column(VATRegistrationNo; VATRegistrationNo)
            {
            }
            column(DocumentType; "Document Type")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(DocumentDate; format("Document Date"))
            {
            }
            column(PostingDate; format("Posting Date"))
            {
            }
            column(Baseretencion; Baseretencion)
            {
            }
            column(PorcentajeRetencion; PorcentajeRetencion)
            {
            }
            column(ImporteRetencion; ImporteRetencion)
            {
            }

            trigger OnPreDataItem()

            begin
                GLEntry.SETFILTER("G/L Account No.", CuentaContable);
                IF (DesdeFecha <> 0D) AND (HastaFecha <> 0D) THEN
                    GLEntry.SETFILTER("Posting Date", '%1..%2', DesdeFecha, HastaFecha);
                GLEntry.SETFILTER(GLEntry."Document Type", '%1|%2', GLEntry."Document Type"::Invoice, GLEntry."Document Type"::"Credit Memo");
            end;

            trigger OnAfterGetRecord()
            var
                PurchInvHeader: Record "Purch. Inv. Header";
                PurchInvLine: Record "Purch. Inv. Line";
                PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
                PurchCrMemoLine: Record "Purch. Cr. Memo Line";
            begin
                BaseRetencion := 0;
                PorcentajeRetencion := 0;
                ImporteRetencion := 0;

                IF "Document Type" = GLEntry."Document Type"::Invoice THEN BEGIN
                    IF PurchInvHeader.GET("Document No.") THEN BEGIN
                        NoProveedor := PurchInvHeader."Buy-from Vendor No.";
                        NombreProveedor := PurchInvHeader."Buy-from Vendor Name";
                        VATRegistrationNo := PurchInvHeader."VAT Registration No.";
                        PurchInvLine.SETRANGE("Document No.", PurchInvHeader."No.");
                        PurchInvLine.SETRANGE(Type, PurchInvLine.Type::"G/L Account");
                        PurchInvLine.SETFILTER("No.", CuentaContable);
                        IF PurchInvLine.FINDFIRST THEN BEGIN
                            BaseRetencion := PurchInvLine."Direct Unit Cost";
                            PorcentajeRetencion := PurchInvLine.Quantity * -100;
                            ImporteRetencion := PurchInvLine.Amount * -1;
                        END;
                    END;
                END ELSE IF "Document Type" = GLEntry."Document Type"::"Credit Memo" THEN BEGIN
                    IF PurchCrMemoHdr.GET("Document No.") THEN BEGIN
                        NoProveedor := PurchCrMemoHdr."Buy-from Vendor No.";
                        NombreProveedor := PurchCrMemoHdr."Buy-from Vendor Name";
                        VATRegistrationNo := PurchInvHeader."VAT Registration No.";
                        PurchCrMemoLine.SETRANGE("Document No.", PurchCrMemoHdr."No.");
                        PurchCrMemoLine.SETRANGE(Type, PurchCrMemoLine.Type::"G/L Account");
                        PurchCrMemoLine.SETFILTER("No.", CuentaContable);
                        IF PurchCrMemoLine.FINDFIRST THEN BEGIN
                            BaseRetencion := PurchCrMemoLine."Direct Unit Cost";
                            PorcentajeRetencion := PurchCrMemoLine.Quantity * -100;
                            ImporteRetencion := PurchCrMemoLine.Amount * -1;
                        END;
                    END;
                END;
            end;

        }
    }


    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(CuentaContable; CuentaContable)
                    { 
                        ApplicationArea = all;
                    }
                    field(DesdeFecha; DesdeFecha)
                    {
                        ApplicationArea = all;
                    }
                    field(HastaFecha; HastaFecha)
                    {
                        ApplicationArea = all;
                        trigger OnValidate()
                        begin
                            IF (HastaFecha <> 0D) and (DesdeFecha > HastaFecha) THEN
                                ERROR('Desde Fecha no puede ser mayor que Hasta Fecha');
                        end;
                    }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }


    trigger OnInitReport()
    var
    begin

        CuentaContable := '4751*';
        GLEntry.SETFILTER("G/L Account No.", CuentaContable);
        IF (DesdeFecha <> 0D) AND (HastaFecha <> 0D) THEN
            GLEntry.SETFILTER("Posting Date", '%1..%2', DesdeFecha, HastaFecha);
        GLEntry.SETFILTER(GLEntry."Document Type", '%1|%2', GLEntry."Document Type"::Invoice, GLEntry."Document Type"::"Credit Memo");

    end;





    var
        TituloLbl: Label 'Declaración periódica retenciónes IRPF';
        NoCuentaLbl: Label 'Nº cuenta';
        ProveedorLbl: Label 'Proveedor';
        NombreProveedorLbl: Label 'Nombre proveedor';
        CIFNIFLbl: Label 'CIF/NIF';
        TipoDocumentoLbl: Label 'Tipo documento';
        NoDocumentoLbl: Label 'Nº documento';
        FechaEmisionLbl: Label 'Fecha emisión documento';
        FechaRegistroLbl: Label 'Fecha registro';
        BaseRetencionLbl: Label 'Base retención';
        PorcRetencionLbl: Label '% retención';
        ImporteLbl: Label 'Importe';
        CuentaContable: code[20];
        DesdeFecha: date;
        HastaFecha: date;
        NoProveedor: code[20];
        NombreProveedor: Text[200];
        VATRegistrationNo: Code[20];
        Baseretencion: Decimal;
        PorcentajeRetencion: Decimal;
        ImporteRetencion: Decimal;



}
