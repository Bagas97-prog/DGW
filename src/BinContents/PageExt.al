pageextension 50232 "Bin Contents Ext" extends "Bin Contents"
{
    layout
    {
        addafter("Quantity (Base)")
        {
            field("Lot Numbers"; LotNo)
            {
                ApplicationArea = All;
                Caption = 'Lot Numbers';
            }
            field("Lot Quantity"; LotQty)
            {
                ApplicationArea = All;
            }
            field("Lot Expiration Date"; LotExp)
            {
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Rec.SetFilter("Quantity (Base)", '>0');
        BuildLotInfo();
    end;

    var
        LotNo: Text;
        LotQty: Text;
        LotExp: Text;

    local procedure BuildLotInfo()
    var
        WarehouseEntry: Record "Warehouse Entry";
        DistinctLots: array[100] of Code[50];
        DistinctExp: array[100] of Date;
        LotCount: Integer;
        i: Integer;
        Found: Boolean;
    begin
        Clear(LotCount);
        Clear(LotNo);
        Clear(LotQty);
        Clear(LotExp);
        Clear(DistinctLots);
        Clear(DistinctExp);
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", Rec."Location Code");
        WarehouseEntry.SetRange("Bin Code", Rec."Bin Code");
        WarehouseEntry.SetRange("Item No.", Rec."Item No.");
        WarehouseEntry.SetRange("Variant Code", Rec."Variant Code");
        WarehouseEntry.SetRange("Unit of Measure Code", Rec."Unit of Measure Code");
        if WarehouseEntry.FindSet() then begin
            repeat
                Found := false;
                for i := 1 to LotCount do
                    if DistinctLots[i] = WarehouseEntry."Lot No." then begin
                        Found := true;
                        break;
                    end;
                if not Found then begin
                    if LotCount >= ArrayLen(DistinctLots) then
                        exit;
                    LotCount += 1;
                    DistinctLots[LotCount] := WarehouseEntry."Lot No.";
                    DistinctExp[LotCount] := WarehouseEntry."Expiration Date";
                end;
            until WarehouseEntry.Next() = 0;
        end;
        for i := 1 to LotCount do begin
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Location Code", Rec."Location Code");
            WarehouseEntry.SetRange("Bin Code", Rec."Bin Code");
            WarehouseEntry.SetRange("Item No.", Rec."Item No.");
            WarehouseEntry.SetRange("Variant Code", Rec."Variant Code");
            WarehouseEntry.SetRange("Unit of Measure Code", Rec."Unit of Measure Code");
            WarehouseEntry.SetRange("Lot No.", DistinctLots[i]);
            WarehouseEntry.CalcSums(Quantity);
            if WarehouseEntry.Quantity > 0 then begin
                if DistinctLots[i] = '' then
                    LotNo += '-;'
                else
                    LotNo += DistinctLots[i] + ';';
                if DistinctLots[i] = '' then
                    LotExp += '-;'
                else
                    LotExp += Format(DistinctExp[i]) + ';';
                LotQty += Format(WarehouseEntry.Quantity) + ';';
            end;
        end;
        if LotNo <> '' then
            LotNo := DelStr(LotNo, StrLen(LotNo), 1);
        if LotQty <> '' then
            LotQty := DelStr(LotQty, StrLen(LotQty), 1);
        if LotExp <> '' then
            LotExp := DelStr(LotExp, StrLen(LotExp), 1);
    end;
}