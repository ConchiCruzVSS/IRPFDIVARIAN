codeunit 70004 "IBA.IRPF.IntegrPaymentProv"
{
    /*[EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.Declaracion 115", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_Decl115(var Rec: Record "IBA.IRPF.Declaracion 115";
    var p_Handled: Boolean)begin
    //p_Handled := true;
    end;
    [EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.Declaracion 123-193", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_Decl123_193(var Rec: Record "IBA.IRPF.Declaracion 123-193";
    var p_Handled: Boolean)begin
    //p_Handled := true;
    end;*/
    [EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.Declaracion IRPF", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_Decl190(var Rec: Record "IBA.IRPF.Declaracion 190";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.Lista Claves Percep", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_ClavesPerecp(var Rec: Record "IBA.IRPF.Claves de Percepcion";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.Lista Tipos Perceptor", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_TiposPerecp(var Rec: Record "IBA.IRPF.Tipo de Perceptor";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.List Subclaves Percep", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_SubclavePercep(var Rec: Record "IBA.IRPF.Subclaves Percepcion";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.Movs. retencion venta", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_MovRetencionVenta(var Rec: Record "IBA.IRPF.Mov. retencion venta";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"IBA.IRPF.Movs. retencion", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_MovRetencion(var Rec: Record "IBA.IRPF.Mov. retencion";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Customer Card", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_Customer(var Rec: Record Customer;
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"General Journal", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_genJnlLine(var Rec: Record "Gen. Journal Line";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"G/L Account Card", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_GLAccountCard(var Rec: Record "G/L Account";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"G/L Registers", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_GLRegister(var Rec: Record "G/L Register";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Posted Purch. Invoice Subform", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_PostPurchInvSubform(var Rec: Record "Purch. Inv. Line";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Posted Purchase Invoice", 'IBA.IRPF.OnBeforeShowFields', '', true, true)]
    local procedure CheckSubscriptionStatus_PostPurchInv(var Rec: Record "Purch. Inv. header";
    var p_Handled: Boolean)
    begin
        //p_Handled := true;
    end;
}
