pageextension 50236 "Whse. Shipment Subform Ext" extends "Whse. Shipment Subform"
{
    // layout
    // {
    //     modify("Qty. to Ship")
    //     {
    //         trigger OnAfterValidate()
    //         var
    //             WSHead: Record "Warehouse Shipment Header";
    //         begin
    //             WSHead.Get(Rec."No.");
    //             if WSHead."Approval Status" <> WSHead."Approval Status"::Open then
    //                 Error('Quantity to Ship tidak dapat diubah karena Approval Status bukan Open.');
    //         end;
    //     }
    // }

    // trigger OnDeleteRecord(): Boolean
    // var
    //     WhseShipmentHeader: Record "Warehouse Shipment Header";
    // begin
    //     if WhseShipmentHeader.Get(Rec."No.") then
    //         if WhseShipmentHeader."Approval Status" <> WhseShipmentHeader."Approval Status"::Open then
    //             Error('Warehouse Shipment tidak dapat dihapus karena Approval Status bukan Open.');
    //     exit(true);
    // end;
}