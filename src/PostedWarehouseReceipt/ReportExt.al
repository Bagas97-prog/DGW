reportextension 50200 "PostWhseReceipt IT" extends PostWhseReceipt
{
    dataset
    {
        add("Posted Whse. Receipt Header")
        {
            column(From; GetFromLocationOrVendor()) { }
            column(Contact; Contact) { }
            column(Phone_No; "Phone No") { }
        }
        add("Posted Whse. Receipt Line")
        {
            column(Source_No_; "Source No.") { }
        }
    }
    var
        WarehouseReciptLine: Record "Posted Whse. Receipt Line";
        TransferHeader: Record "Transfer Receipt Header";
        PurchaseHeader: Record "Purchase Header";
        From: Text[200];

    procedure GetFromLocationOrVendor(): Text[200]
    begin
        Clear(From);
        From := 'default';
        WarehouseReciptLine.SetRange("No.", "Posted Whse. Receipt Header"."No.");
        if WarehouseReciptLine.FindFirst() then begin
            if WarehouseReciptLine."Source Document" = Enum::"Warehouse Activity Source Document"::"Inbound Transfer" then begin
                From := WarehouseReciptLine."Posted Source No.";
                if TransferHeader.Get(WarehouseReciptLine."Posted Source No.") then begin
                    From := TransferHeader."Transfer-from Name";
                end;
            end;
            if WarehouseReciptLine."Source Document" = Enum::"Warehouse Activity Source Document"::"Purchase Order" then begin
                From := WarehouseReciptLine."Posted Source No.";
                if PurchaseHeader.Get(Enum::"Purchase Document Type"::Order, WarehouseReciptLine."Source No.") then begin
                    From := PurchaseHeader."Buy-from Vendor Name";
                end;
            end;
        end;
        exit(From);
    end;
}
