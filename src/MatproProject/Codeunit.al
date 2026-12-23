codeunit 50209 MatproProject
{
    Permissions =
        tabledata "Item Ledger Entry" = r,
        tabledata "Matpro Request" = rimd;

    [ServiceEnabled]
    procedure GetRemainingQty(ItemCode: Code[20]) Result: Text
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        MatproRequest: Record "Matpro Request";
        JObject: JsonObject;
        StockQty: Decimal;
        RequestQty: Decimal;
        AvailableQty: Decimal;
    begin
        // Stock
        ItemLedgerEntry.SetRange("Item No.", ItemCode);
        ItemLedgerEntry.SetFilter("Location Code", 'JBK-WMS');
        ItemLedgerEntry.SetRange(Open, true);
        ItemLedgerEntry.CalcSums("Remaining Quantity");
        StockQty := ItemLedgerEntry."Remaining Quantity";

        // Request
        MatproRequest.SetRange(SKU, ItemCode);
        MatproRequest.SetFilter("Remaining Quantity", '> %1', 0);
        MatproRequest.SetRange(Status, MatproRequest.Status::Released);
        MatproRequest.CalcSums("Remaining Quantity");
        RequestQty := MatproRequest."Remaining Quantity";

        // Available
        AvailableQty := StockQty - RequestQty;
        if AvailableQty <= 0 then
            AvailableQty := 0;

        // JSON
        Clear(JObject);
        JObject.Add('remainingQty', StockQty);
        JObject.Add('outstandingRequestedQty', RequestQty);
        JObject.Add('availableQty', AvailableQty);
        JObject.WriteTo(Result);
    end;

    [ServiceEnabled]
    // procedure InsertMatproRequest(DocumentNo: Code[30]; LineNo: Integer; ItemCode: Code[20]; Quantity: Decimal; PIC: Text[100]; ProfitCenter: Text[100]) Result: Text
    procedure InsertMatproRequest(DocumentNo: Code[30]; LineNo: Integer; ItemCode: Code[20]; Quantity: Decimal; PIC: Text[100]; ProfitCenter: Text[100]; RequestDate: Date; ApprovedDate: Date) Result: Text
    var
        Json: JsonObject;
        MatproRequest: Record "Matpro Request";
    begin
        if DocumentNo = '' then
            Error('DocumentNo wajib diisi');
        if LineNo = 0 then
            Error('LineNo tidak boleh 0');
        if ItemCode = '' then
            Error('ItemCode wajib diisi');
        if Quantity <= 0 then
            Error('Quantity harus lebih dari 0');
        if MatproRequest.Get(DocumentNo, LineNo) then
            Error('Data dengan DocumentNo %1 dan LineNo %2 sudah ada', DocumentNo, LineNo);
        MatproRequest.Init();
        MatproRequest."Matpro Request No" := DocumentNo;
        MatproRequest."Matpro Request Line No" := LineNo;
        MatproRequest.PIC := PIC;
        MatproRequest."Profit Center" := ProfitCenter;
        // MatproRequest."Request Date" := WorkDate();
        MatproRequest."Request Date" := RequestDate;
        MatproRequest."Approved Date" := ApprovedDate;
        MatproRequest.Validate(SKU, ItemCode);
        MatproRequest.Validate(Quantity, Quantity);
        MatproRequest."Remaining Quantity" := Quantity;
        MatproRequest.Status := MatproRequest.Status::Released;
        MatproRequest.Insert(true);
        Json.Add('status', 'success');
        Json.Add('message', 'Data berhasil diinsert');
        Json.Add('documentNo', DocumentNo);
        Json.Add('lineNo', LineNo);
        Json.WriteTo(Result);
        exit(Result);
    end;

    [ServiceEnabled]
    procedure CancelMatproRequest(DocumentNo: Code[30]; LineNo: Integer) Result: Text
    var
        Json: JsonObject;
        MatproRequest: Record "Matpro Request";
    begin
        if DocumentNo = '' then
            Error('DocumentNo wajib diisi');
        if LineNo = 0 then
            Error('LineNo tidak boleh 0');
        if not MatproRequest.Get(DocumentNo, LineNo) then
            Error('Data dengan DocumentNo %1 dan LineNo %2 tidak ditemukan', DocumentNo, LineNo);
        if MatproRequest.Status = MatproRequest.Status::Canceled then
            Error('Data dengan DocumentNo %1 dan LineNo %2 sudah dibatalkan', DocumentNo, LineNo);
        MatproRequest.Status := MatproRequest.Status::Canceled;
        MatproRequest.Modify();
        Json.Add('status', 'success');
        Json.Add('message', 'Data berhasil dibatalkan');
        Json.Add('documentNo', DocumentNo);
        Json.Add('lineNo', LineNo);
        Json.WriteTo(Result);
        exit(Result);
    end;

    [ServiceEnabled]
    procedure UpdateReceivedMatproRequest(DocumentNo: Code[30]; LineNo: Integer; ReceivedQuantity: Decimal) Result: Text
    var
        Json: JsonObject;
        MatproRequest: Record "Matpro Request";
        varReceivedQuantity: Decimal;
        varShippednotReceived: Decimal;
        SOLine: Record "Sales Line";
        ShippedQty: Decimal;
    begin
        if DocumentNo = '' then
            Error('DocumentNo wajib diisi');
        if LineNo = 0 then
            Error('LineNo tidak boleh 0');
        if not MatproRequest.Get(DocumentNo, LineNo) then
            Error('Request dengan DocumentNo %1 dan LineNo %2 tidak ditemukan, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if MatproRequest.Status = MatproRequest.Status::Canceled then
            Error('Request dengan DocumentNo %1 dan LineNo %2 sudah dibatalkan, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if MatproRequest.Status = MatproRequest.Status::Closed then
            Error('Request dengan DocumentNo %1 dan LineNo %2 sudah ditutup, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if MatproRequest.Status = MatproRequest.Status::Completed then
            Error('Request dengan DocumentNo %1 dan LineNo %2 sudah selesai, gagal untuk menambah quantity received', DocumentNo, LineNo);
        varReceivedQuantity := MatproRequest."Quantity Received" + ReceivedQuantity;
        if varReceivedQuantity > MatproRequest.Quantity then
            Error('Data dengan DocumentNo %1 dan LineNo %2 quantity received tidak bisa melebihi quantity requested, gagal untuk menambah quantity received', DocumentNo, LineNo);
        SOLine.SetRange("Matpro Request No", DocumentNo);
        SOLine.SetRange("Matpro Request Line No", LineNo);
        if SOLine.FindSet() then begin
            SOLine.CalcSums("Quantity Shipped");
            ShippedQty := SOLine."Quantity Shipped";
        end
        else
            ShippedQty := 0;
        varShippednotReceived := ShippedQty - MatproRequest."Quantity Received";
        if ReceivedQuantity > varShippednotReceived then
            Error('Data dengan DocumentNo %1 dan LineNo %2 quantity received tidak bisa melebihi quantity shipped, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if varReceivedQuantity = MatproRequest.Quantity then
            MatproRequest.Status := MatproRequest.Status::Completed else
            MatproRequest.Status := MatproRequest.Status::"Partial Received";
        MatproRequest."Quantity Received" += ReceivedQuantity;
        MatproRequest.Modify();
        Json.Add('status', 'success');
        Json.Add('message', 'Data berhasil di update');
        Json.Add('documentNo', DocumentNo);
        Json.Add('lineNo', LineNo);
        Json.WriteTo(Result);
        exit(Result);
    end;

    [ServiceEnabled]
    procedure GetShippedQty(DocumentNo: Code[30]; LineNo: Integer) Result: Decimal
    var
        SOLine: Record "Sales Line";
    begin
        SOLine.SetRange("Matpro Request No", DocumentNo);
        SOLine.SetRange("Matpro Request Line No", LineNo);
        SOLine.CalcSums("Quantity Shipped");
        exit(SOLine."Quantity Shipped");
    end;

    [ServiceEnabled]
    procedure GetShipmentData(MatproRequestNo: Code[50]; MatproRequestLineNo: Integer): Text
    var
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesShipmentHeader: Record "Sales Shipment Header";

        ShipmentArray: JsonArray;
        ShipmentObject: JsonObject;
        ResponseObject: JsonObject;

        Result: Text;
    begin
        // Filter Sales Order Line berdasarkan Matpro Request
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Matpro Request No", MatproRequestNo);
        SalesLine.SetRange("Matpro Request Line No", MatproRequestLineNo);

        if SalesLine.FindSet() then
            repeat
                // Cari shipment berdasarkan Sales Order No. dan Line No.
                SalesShipmentLine.Reset();
                SalesShipmentLine.SetRange(
                    "Order No.",
                    SalesLine."Document No."
                );
                SalesShipmentLine.SetRange(
                    "Order Line No.",
                    SalesLine."Line No."
                );

                if SalesShipmentLine.FindSet() then
                    repeat
                        // Ambil Posting Date dari Shipment Header
                        if SalesShipmentHeader.Get(
                            SalesShipmentLine."Document No."
                        ) then begin

                            Clear(ShipmentObject);

                            ShipmentObject.Add(
                                'documentNo',
                                SalesShipmentLine."Document No."
                            );

                            ShipmentObject.Add(
                                'shipToName',
                                    SalesShipmentHeader."Ship-to Name"
                            );

                            ShipmentObject.Add(
                                'shipToAddress',
                                    SalesShipmentHeader."Ship-to Address"
                            );

                            ShipmentObject.Add(
                                'quantity',
                                SalesShipmentLine.Quantity
                            );

                            ShipmentObject.Add(
                                'postingDate',
                                Format(
                                    SalesShipmentHeader."Posting Date",
                                    0,
                                    9
                                )
                            );

                            ShipmentArray.Add(ShipmentObject);
                        end;
                    until SalesShipmentLine.Next() = 0;

            until SalesLine.Next() = 0;

        // Bungkus array menjadi JSON response
        ResponseObject.Add('success', true);
        ResponseObject.Add('matproRequestNo', MatproRequestNo);
        ResponseObject.Add('matproRequestLineNo', MatproRequestLineNo);
        ResponseObject.Add('data', ShipmentArray);

        ResponseObject.WriteTo(Result);

        exit(Result);
    end;
}