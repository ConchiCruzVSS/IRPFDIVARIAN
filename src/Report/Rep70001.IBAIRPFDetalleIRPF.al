report 70001 "IBA.IRPF.Detalle IRPF"
{
    ApplicationArea = All;
    Caption = 'Detalle IRPF';
    DefaultLayout = RDLC;
    RDLCLayout = './src/Report/RDLC/IBA.IRPF.Detalle IRPF.rdl';
    UsageCategory = ReportsAndAnalysis;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem(NACIONAL;
        "IBA.IRPF.Mov. retencion")
        {
            DataItemTableView = SORTING("Tipo de Perceptor", "Clave de Percepcion", "CIF/NIF", "Modo de percepcion M111-180", "No. inmueble proveedor");
            RequestFilterFields = "No. proveedor", "Fecha registro", "% retencion", "Tipo de Perceptor", "Clave de Percepcion";

            column(CompanyName;
            CompanyName)
            {
            }
            column(Workdate;
            WorkDate)
            {
            }
            column(w_filtro;
            w_filtro)
            {
            }
            column(w_tipo;
            w_tipo)
            {
            }
            column(w_clave;
            w_clave)
            {
            }
            column(W_base;
            W_base)
            {
            }
            column(w_ret;
            w_ret)
            {
            }
            column(Fecha_registro;
            "Fecha registro")
            {
            }
            column(No_Proveedor;
            "No. proveedor")
            {
            }
            column(Cta_retencion;
            "Cta. retencion")
            {
            }
            column(Descripcion;
            Descripcion)
            {
            }
            column(Cif_Nif;
            "CIF/NIF")
            {
            }
            column(Tipo_Perceptor;
            "Tipo de Perceptor")
            {
            }
            column(Clave_Percepcion;
            "Clave de Percepcion")
            {
            }
            column(Base_retencion;
            "Base retencion (DL)")
            {
            }
            column(Porc_Retencion;
            "% retencion")
            {
            }
            column(Import_retencion;
            "Importe retencion (DL)")
            {
            }
            column(w_tipo_informe;
            w_tipo_informe)
            {
            }
            column(w_total;
            w_total)
            {
            }
            column(W_IMPRIMIR;
            W_IMPRIMIR)
            {
            }
            column(w_territorio;
            w_territorio)
            {
            }
            column(Epigrafes;
            "Epigrafes modelo 111")
            {
            }
            column(Modo;
            "Modo de percepcion M111-180")
            {
            }
            column(NumPerceptores;
            NumPerceptores)
            {
            }
            column(BaseRetencion;
            BaseRetencion)
            {
            }
            column(TotalBaseRetencion;
            TotalBaseRetencion)
            {
            }
            column(ImpRetencion;
            ImpRetencion)
            {
            }
            column(TotalImpRetencion;
            TotalImpRetencion)
            {
            }
            trigger OnAfterGetRecord()
            begin
                W_IMPRIMIR := true;
                w_total_base += "Base retencion (DL)";
                w_total_ret += "Importe retencion (DL)";
                if (w_tipo <> "Tipo de Perceptor") or (w_clave <> "Clave de Percepcion") then w_total := true;
                if (W_IMPRIMIR) then begin
                    if (w_tipo_informe = 1) then begin
                        w_clave := "Clave de Percepcion";
                        w_tipo := "Tipo de Perceptor";
                        if w_total then begin
                            w_total := false;
                            W_base := "Base retencion (DL)";
                            w_ret := "Importe retencion (DL)";
                        end
                        else begin
                            W_base += "Base retencion (DL)";
                            w_ret += "Importe retencion (DL)";
                        end;
                    end;
                end;
                if w_txtCifNif <> "CIF/NIF" then W_CONT += 1;
                w_txtCifNif := "CIF/NIF";
                if W_IMPRIMIR then begin
                    if w_total and (w_tipo_informe = 0) then begin
                        w_total := false;
                        W_base := 0;
                        w_ret := 0;
                        w_clave := "Clave de Percepcion";
                        w_tipo := "Tipo de Perceptor";
                    end;
                    if w_tipo_informe = 0 then begin
                        W_base += "Base retencion (DL)";
                        w_ret += "Importe retencion (DL)";
                    end;
                end;
                if ClavePerceptor = '' then begin
                    ClavePerceptor := NACIONAL."Clave de Percepcion";
                    if CIFPerceptor = '' then begin
                        CIFPerceptor := NACIONAL."CIF/NIF";
                        NumPerceptores := 1;
                        BaseRetencion := "Base retencion (DL)";
                        TotalBaseRetencion += "Base retencion (DL)";
                        ImpRetencion := "Importe retencion (DL)";
                        TotalImpRetencion += "Importe retencion (DL)";
                        ModoPercepcion := NACIONAL."Modo de percepcion M111-180";
                        NoInmueble := NACIONAL."No. inmueble proveedor";
                    end;
                end
                else if ClavePerceptor = NACIONAL."Clave de Percepcion" then begin
                    if CIFPerceptor <> NACIONAL."CIF/NIF" then begin
                        CIFPerceptor := NACIONAL."CIF/NIF";
                        NumPerceptores += 1;
                        ModoPercepcion := NACIONAL."Modo de percepcion M111-180";
                        NoInmueble := NACIONAL."No. inmueble proveedor";
                    end
                    else begin
                        if ModoPercepcion <> NACIONAL."Modo de percepcion M111-180" then begin
                            ModoPercepcion := NACIONAL."Modo de percepcion M111-180";
                            NoInmueble := NACIONAL."No. inmueble proveedor";
                        end
                        else begin
                            if NoInmueble <> NACIONAL."No. inmueble proveedor" then begin
                                NoInmueble := NACIONAL."No. inmueble proveedor";
                            end;
                        end;
                    end;
                    BaseRetencion += "Base retencion (DL)";
                    TotalBaseRetencion += "Base retencion (DL)";
                    ImpRetencion += "Importe retencion (DL)";
                    TotalImpRetencion += "Importe retencion (DL)";
                end
                else if ClavePerceptor <> NACIONAL."Clave de Percepcion" then begin
                    ClavePerceptor := NACIONAL."Clave de Percepcion";
                    CIFPerceptor := NACIONAL."CIF/NIF";
                    NumPerceptores := 1;
                    BaseRetencion := "Base retencion (DL)";
                    TotalBaseRetencion += "Base retencion (DL)";
                    ImpRetencion := "Importe retencion (DL)";
                    TotalImpRetencion += "Importe retencion (DL)";
                    ModoPercepcion := NACIONAL."Modo de percepcion M111-180";
                    NoInmueble := NACIONAL."No. inmueble proveedor";
                end;
            end;

            trigger OnPreDataItem()
            begin
                w_filtro := NACIONAL.GetFilters;
                if w_ter = 0 then w_territorio := 'TERRITORIO COMUN';
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group("Tipo Informe")
                {
                    Caption = 'Tipo Informe';

                    field(w_tipo_informe; w_tipo_informe)
                    {
                        ApplicationArea = All;
                        Caption = 'Tipo informe';
                    }
                }
                group(Territorio)
                {
                    Caption = 'Territorio';
                    Visible = false;

                    field(w_ter; w_ter)
                    {
                        ApplicationArea = All;
                        Caption = 'Territorio';
                    }
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
    }
    trigger OnInitReport()
    begin
        "IBA.IRPF.OnBeforeExecuteReport"(Handled);
        if Handled then begin
            Error(HandledError);
        end;
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_tipo_informe: Option Detallado,Resumido;
        w_filtro: Text[250];
        w_total_base: Decimal;
        w_total_ret: Decimal;
        RecMov: Record "IBA.IRPF.Mov. retencion";
        W_base: Decimal;
        w_ret: Decimal;
        w_tipo: Code[10];
        w_clave: Code[10];
        w_total: Boolean;
        w_territorio: Code[20];
        w_ter: Option " ","Territorio común",Bilbao,Total;
        W_IMPRIMIR: Boolean;
        W_CONT: Integer;
        w_desc: Text;
        w_txtCifNif: Text[20];
        "// var INC-2015-10-46478": Integer;
        ClavePerceptor: Code[20];
        NumPerceptores: Integer;
        CIFPerceptor: Text[20];
        BaseRetencion: Decimal;
        TotalBaseRetencion: Decimal;
        ImpRetencion: Decimal;
        TotalImpRetencion: Decimal;
        NoInmueble: Code[10];
        ModoPercepcion: Option " ",Dinerarias,Especie;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeExecuteReport"(var p_Handled: Boolean)
    begin
    end;
}
