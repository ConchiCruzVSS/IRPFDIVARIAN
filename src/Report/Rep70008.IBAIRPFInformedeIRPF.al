report 70008 "IBA.IRPF.Informe de IRPF"
{
    ApplicationArea = All;
    Caption = 'Informe de IRPF';
    DefaultLayout = RDLC;
    RDLCLayout = './src/Report/RDLC/IBA.IRPF.Informe de IRPF.rdl';
    UsageCategory = ReportsAndAnalysis;
    AdditionalSearchTerms = 'IRPF';

    dataset
    {
        dataitem(Vendor;
        Vendor)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Date Filter";

            column(w_territorio;
            w_territorio)
            {
            }
            column(CompanyName;
            CompanyName)
            {
            }
            column(Workdate;
            WorkDate)
            {
            }
            column(ImprimeDetalle;
            ImprimeDetalle)
            {
            }
            column(PorTrimestre;
            PorTrimestre)
            {
            }
            dataitem(NACIONAL;
            "IBA.IRPF.Mov. retencion")
            {
                DataItemLink = "No. proveedor" = FIELD("No."), "Fecha registro" = FIELD("Date Filter");
                DataItemTableView = SORTING("Tipo de Perceptor", "Clave de Percepcion", "Descripcion");

                column(Vendor_No;
                Vendor."No.")
                {
                }
                column(Vendor_Name;
                Vendor.Name)
                {
                }
                column(Vendor_VAT_Number;
                Vendor."VAT Registration No.")
                {
                }
                column(Retencion_Porc;
                NACIONAL."% Retencion")
                {
                }
                column(Base;
                NACIONAL."Base retencion (DL)")
                {
                }
                column(Importe_Retencion;
                NACIONAL."Importe retencion (DL)")
                {
                }
                column(BaseTrimestre1;
                BaseTrimestre[1])
                {
                }
                column(BaseTrimestre2;
                BaseTrimestre[2])
                {
                }
                column(BaseTrimestre3;
                BaseTrimestre[3])
                {
                }
                column(BaseTrimestre4;
                BaseTrimestre[4])
                {
                }
                column(RetencionTrimestre1;
                RetencionTrimestre[1])
                {
                }
                column(RetencionTrimestre2;
                RetencionTrimestre[2])
                {
                }
                column(RetencionTrimestre3;
                RetencionTrimestre[3])
                {
                }
                column(RetencionTrimestre4;
                RetencionTrimestre[4])
                {
                }
                trigger OnAfterGetRecord()
                begin
                    w_blnActualizaMatriz := true;
                    w_decBaseRet := "Base retencion (DL)";
                    w_decImpRet := "Importe retencion (DL)";
                    w_decBaseRetTOT += "Base retencion (DL)";
                    w_decImpRetTOT += "Importe retencion (DL)";
                    if w_intContMatriz > 0 then begin
                        for w_intAux := 1 to w_intContMatriz do begin
                            if NACIONAL."% Retencion" = w_decMatrixPorc[w_intAux] then w_blnActualizaMatriz := false;
                        end;
                        if w_blnActualizaMatriz then begin
                            w_intContMatriz += 1;
                            w_decMatrixPorc[w_intContMatriz] := NACIONAL."% Retencion";
                        end;
                    end
                    else begin
                        w_decMatrixPorc[1] := NACIONAL."% Retencion";
                        w_intContMatriz := 1;
                    end;
                    //Buscamos el elemento de la matriz que corresponde
                    for w_intAux := 1 to w_intContMatriz do begin
                        if NACIONAL."% Retencion" = w_decMatrixPorc[w_intAux] then w_intIndice := w_intAux;
                    end;
                    w_decBases[w_intIndice] := w_decBases[w_intIndice] + "Base retencion (DL)";
                    w_decCuotas[w_intIndice] := w_decCuotas[w_intIndice] + "Importe retencion (DL)";
                    if (NACIONAL."Fecha registro" >= DMY2Date(1, 1, Año)) and (NACIONAL."Fecha registro" <= DMY2Date(31, 3, Año)) then x := 1;
                    if (NACIONAL."Fecha registro" >= DMY2Date(1, 4, Año)) and (NACIONAL."Fecha registro" <= DMY2Date(30, 6, Año)) then x := 2;
                    if (NACIONAL."Fecha registro" >= DMY2Date(1, 7, Año)) and (NACIONAL."Fecha registro" <= DMY2Date(30, 9, Año)) then x := 3;
                    if (NACIONAL."Fecha registro" >= DMY2Date(1, 10, Año)) and (NACIONAL."Fecha registro" <= DMY2Date(31, 12, Año)) then x := 4;
                    if x <> 0 then begin
                        BaseTrimestre[x] += "Base retencion (DL)";
                        RetencionTrimestre[x] += "Importe retencion (DL)";
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if PorTrimestre then NACIONAL.SetRange(NACIONAL."Fecha registro", DMY2Date(1, 1, Año), DMY2Date(31, 12, Año));
                end;
            }
            trigger OnAfterGetRecord()
            begin
                if Vendor."IBA.IRPF.Clave de Percepcion" <> '' then
                    if w_recClaveRet.Get(Vendor."IBA.IRPF.Tipo de Perceptor", Vendor."IBA.IRPF.Clave de Percepcion") then
                        w_decPorcRet := w_recClaveRet."% Retencion"
                    else
                        w_decPorcRet := 0;
                Clear(BaseTrimestre);
                Clear(RetencionTrimestre);
            end;
        }
        dataitem(MATRIZ;
        "Integer")
        {
            DataItemTableView = SORTING(Number) ORDER(Ascending);

            column(w_decMatrixPorc;
            w_decMatrixPorc[w_intAux])
            {
            }
            column(w_decBases;
            w_decBases[w_intAux])
            {
            }
            column(w_decCuotas;
            w_decCuotas[w_intAux])
            {
            }
            trigger OnAfterGetRecord()
            begin
                w_intAux += 1;
                w_decTotalBases += w_decBases[w_intAux];
                w_decTotalCuotas += w_decCuotas[w_intAux];
            end;

            trigger OnPreDataItem()
            begin
                SetRange(Number, 1, w_intContMatriz);
                Clear(w_intAux);
            end;
        }
        dataitem(TOTAL1;
        "Integer")
        {
            DataItemTableView = SORTING(Number) ORDER(Ascending);

            column(Total;
            'T')
            {
            }
            column(w_decTotalBases;
            w_decTotalBases)
            {
            }
            column(w_decTotalCuotas;
            w_decTotalCuotas)
            {
            }
            trigger OnPreDataItem()
            begin
                SetRange(Number, 1, 1);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(Control1100234001)
                {
                    ShowCaption = false;

                    field(ImprimeDetalle; ImprimeDetalle)
                    {
                        ApplicationArea = All;
                        Caption = 'Imprime detalle';
                    }
                    field("Año"; Año)
                    {
                        ApplicationArea = All;
                        Caption = 'Año impresión por trimestre';
                    }
                }
            }
        }
        actions
        {
        }
        trigger OnOpenPage()
        begin
            Año := Date2DMY(Today, 3);
            VisibleAoImpresion := false;
        end;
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

    trigger OnPreReport()
    begin
        if (PorTrimestre) and (Año < 1900) or (Año > 2100) then Error('Si marca impresión por trimestre debe especificar un año correctamente');
    end;

    var
        Handled: Boolean;
        HandledError: label '', locked = true;
        w_filtro: Text[250];
        w_territorio: Code[20];
        w_decBaseRet: Decimal;
        w_decImpRet: Decimal;
        w_decBaseRetTOT: Decimal;
        w_decImpRetTOT: Decimal;
        w_decPorcRet: Decimal;
        w_recClaveRet: Record "IBA.IRPF.Claves de Percepcion";
        w_intContMatriz: Integer;
        w_decMatrixPorc: array[100] of Decimal;
        w_intAux: Integer;
        w_blnActualizaMatriz: Boolean;
        w_decBases: array[100] of Decimal;
        w_decCuotas: array[100] of Decimal;
        w_decTotalBases: Decimal;
        w_decTotalCuotas: Decimal;
        w_intIndice: Integer;
        ImprimeDetalle: Boolean;
        PorTrimestre: Boolean;
        "Año": Integer;
        BaseTrimestre: array[4] of Decimal;
        RetencionTrimestre: array[4] of Decimal;
        x: Integer;
        VisibleAoImpresion: Boolean;

    [IntegrationEvent(false, false)]
    procedure "IBA.IRPF.OnBeforeExecuteReport"(var p_Handled: Boolean)
    begin
    end;
}
