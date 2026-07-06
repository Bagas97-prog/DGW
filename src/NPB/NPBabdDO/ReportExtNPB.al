reportextension 50201 "Nota Pengambilan Barang Ext" extends "Nota Pengambilan Barang"
{
    dataset
    {
        add("Warehouse Shipment Header")
        {
            column(GetShipto; GetShipto("Warehouse Shipment Header"."No.")) { }
            column(GetSOContact; GetSOContact("Warehouse Shipment Header"."No.")) { }
            column(Expedisi; Expedisi) { }
            column(SJBP; Description) { }
        }
    }
    local Procedure GetShipto(WSNo: Code[30]) Shipto: Text;
    Var
        WSL: Record "Warehouse Shipment Line";
        SO: Record "Sales Header";
    begin
        WSL.SetRange("No.", WSNo);
        if WSL.FindFirst() then begin
            SO.SetRange("No.", WSL."Source No.");
            if SO.FindFirst() then exit(SO."Ship-to Address");
        end;
    end;

    local Procedure GetSOContact(WSNo: Code[30]) Contact: Text;
    Var
        WSL: Record "Warehouse Shipment Line";
        SO: Record "Sales Header";
    begin
        WSL.SetRange("No.", WSNo);
        if WSL.FindFirst() then begin
            SO.SetRange("No.", WSL."Source No.");
            if SO.FindFirst() then exit(SO."Ship-to Contact");
        end;
    end;
}