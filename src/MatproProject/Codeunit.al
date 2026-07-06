codeunit 50209 MatproProject
{
    Permissions =
        tabledata "Item Ledger Entry" = r,
        tabledata "Matpro Request" = rimd;

    // [ServiceEnabled]
    // procedure Ping(): Text
    // begin
    //     exit('PONG');
    // end;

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
    procedure InsertMatproRequest(DocumentNo: Code[30]; LineNo: Integer; ItemCode: Code[20]; Quantity: Decimal; PIC: Text[100]; ProfitCenter: Text[100]) Result: Text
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
        MatproRequest.Validate(SKU, ItemCode);
        MatproRequest.Validate(Quantity, Quantity);
        MatproRequest."Remaining Quantity" := Quantity;
        MatproRequest.Status := MatproRequest.Status::Released;
        MatproRequest.Insert();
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
    begin
        if DocumentNo = '' then
            Error('DocumentNo wajib diisi');
        if LineNo = 0 then
            Error('LineNo tidak boleh 0');
        if not MatproRequest.Get(DocumentNo, LineNo) then
            Error('Request dengan DocumentNo %1 dan LineNo %2 tidak ditemukan, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if MatproRequest.Status = MatproRequest.Status::Canceled then
            Error('Request dengan DocumentNo %1 dan LineNo %2 sudah dibatalkan, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if MatproRequest.Status = MatproRequest.Status::Completed then
            Error('Request dengan DocumentNo %1 dan LineNo %2 sudah selesai, gagal untuk menambah quantity received', DocumentNo, LineNo);
        varReceivedQuantity := MatproRequest."Quantity Received" + ReceivedQuantity;
        if varReceivedQuantity > MatproRequest.Quantity then
            Error('Data dengan DocumentNo %1 dan LineNo %2 quantity received tidak bisa melebihi quantity requested, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if varReceivedQuantity > MatproRequest."Quantity Shipped" then
            Error('Data dengan DocumentNo %1 dan LineNo %2 quantity received tidak bisa melebihi quantity shipped, gagal untuk menambah quantity received', DocumentNo, LineNo);
        if varReceivedQuantity = MatproRequest.Quantity then
            MatproRequest.Status := MatproRequest.Status::Completed else
            MatproRequest.Status := MatproRequest.Status::"In Progress";
        MatproRequest.Modify();
        Json.Add('status', 'success');
        Json.Add('message', 'Data berhasil di update');
        Json.Add('documentNo', DocumentNo);
        Json.Add('lineNo', LineNo);
        Json.WriteTo(Result);
        exit(Result);
    end;
}