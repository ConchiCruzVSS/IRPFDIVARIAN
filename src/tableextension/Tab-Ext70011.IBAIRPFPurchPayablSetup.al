tableextension 70011 "IBA.IRPF.Purch & Payabl. Setup" extends "Purchases & Payables Setup"
{
    fields
    {
        field(70000; "IBA.IRPF.No ser. inmueble prov"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Nº serie inmueble proveedor';
            Description = 'IRPF';
            TableRelation = "No. Series";
        }
    }
}
