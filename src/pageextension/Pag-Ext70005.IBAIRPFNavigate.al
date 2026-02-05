pageextension 70005 "IBA.IRPF.Navigate" extends Navigate
{
    layout
    {
    }
    actions
    {
    }
    //PromotedActionCategories = 'Nuevo,Procesar,Informar,Buscar por';
    procedure "IBA.IRPF.InsertIntoDocEntry_ext"(DocTableID: Integer;
    DocType: Option Quote,Order,Invoice,"Credit Memo","Blanket Order","Return Order"," ";
    DocTableName: Text[1024];
    DocNoOfRecords: Integer) //IBA NPC Pasar a BC14
    var
    begin
        IF DocNoOfRecords = 0 THEN EXIT;
        Rec.INIT;
        Rec."Entry No." := Rec."Entry No." + 1;
        Rec."Table ID" := DocTableID;
#pragma warning disable AL0603
        Rec."Document Type" := DocType;
#pragma warning restore AL0603
        Rec."Table Name" := COPYSTR(DocTableName, 1, MAXSTRLEN(Rec."Table Name"));
        Rec."No. of Records" := DocNoOfRecords;
        Rec.INSERT;
    end;

    var
        w_recMovRet: Record "IBA.IRPF.Mov. retencion";
        w_recMovRetVenta: Record "IBA.IRPF.Mov. retencion venta";
}
