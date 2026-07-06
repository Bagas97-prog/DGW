// codeunit 50202 "TestService"
// {
//     [ServiceEnabled]
//     procedure Ping(): Text
//     begin
//         exit('PONG');
//     end;


//     [ServiceEnabled]
//     procedure GetRemainingQty(ItemCode: Code[20]) Result: Text
//     var
//         ItemLedgerEntry: Record "Item Ledger Entry";
//         MatproRequest: Record "Matpro Request";
//         JObject: JsonObject;
//         StockQty: Decimal;
//         RequestQty: Decimal;
//         AvailableQty: Decimal;
//     begin
//         // Stock
//         ItemLedgerEntry.SetRange("Item No.", ItemCode);
//         ItemLedgerEntry.SetFilter("Location Code", 'JBK-WMS');
//         ItemLedgerEntry.SetRange(Open, true);
//         ItemLedgerEntry.CalcSums("Remaining Quantity");
//         StockQty := ItemLedgerEntry."Remaining Quantity";

//         // Request
//         MatproRequest.SetRange(SKU, ItemCode);
//         MatproRequest.SetFilter("Remaining Quantity", '> %1', 0);
//         MatproRequest.SetRange(Status, MatproRequest.Status::Released);
//         MatproRequest.CalcSums("Remaining Quantity");
//         RequestQty := MatproRequest."Remaining Quantity";

//         // Available
//         AvailableQty := StockQty - RequestQty;
//         if AvailableQty <= 0 then
//             AvailableQty := 0;

//         // JSON
//         Clear(JObject);
//         JObject.Add('remainingQty', StockQty);
//         JObject.Add('outstandingRequestedQty', RequestQty);
//         JObject.Add('availableQty', AvailableQty);
//         JObject.WriteTo(Result);
//     end;
// }