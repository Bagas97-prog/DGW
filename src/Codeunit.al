codeunit 50204 "Codeunit IT"
{
    Permissions = TableData "Sales Invoice Header" = m;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterInsertInvoiceHeader', '', false, false)]
    local procedure OnAfterInsertInvoiceHeader(var SalesHeader: Record "Sales Header"; var SalesInvHeader: Record "Sales Invoice Header")
    begin
        SalesInvHeader."Tempo Date" := SalesHeader."Tempo Date";
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterInsertShipmentHeader', '', false, false)]
    local procedure OnAfterInsertShipmentHeader(
        var SalesHeader: Record "Sales Header";
        var SalesShipmentHeader: Record "Sales Shipment Header")
    begin
        SalesShipmentHeader."Tempo Type" := SalesHeader."Tempo Type";
    end;


    procedure GetDimensionSetEntry(DimCode: Code[50]; DimSetID: Integer): Code[50]
    var
        DimSetEntry: Record "Dimension Set Entry";
    begin
        if DimSetEntry.Get(DimSetID, DimCode) then
            exit(DimSetEntry."Dimension Value Code");
        exit('');
    end;



    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", 'OnGetSingleOutboundDocOnAfterSetFilters', '', false, false)]
    // local procedure ExcludeSalesOrder(var WhseRqst: Record "Warehouse Request"; WhseShptHeader: Record "Warehouse Shipment Header")
    // begin
    //     if WhseShptHeader."Shipment Type" = WhseShptHeader."Shipment Type"::"Internal" then WhseRqst.SetFilter("Source Document", '<>%1', WhseRqst."Source Document"::"Sales Order");
    //     if WhseShptHeader."Shipment Type" = WhseShptHeader."Shipment Type"::"Sales" then WhseRqst.SetRange("Destination No.", WhseShptHeader."Customer No");
    // end;
}