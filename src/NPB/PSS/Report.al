reportextension 50203 "Report Delivery Order Ext" extends "Report Delivery Order"
{
    dataset
    {
        add("Sales Shipment Header")
        {
            column(Expedisi; Expedisi) { }
            column(jenis_Kendaraan; "jenis Kendaraan") { }
            column(SJBP; Description) { }
        }
        add("Sales Shipment Line")
        {
            column(Quantity_IT; BaseQty()) { }
            column(Uom_IT; BaseUom()) { }
        }
    }

    local procedure BaseQty() BaseQty: Decimal
    begin
        if "Sales Shipment Line"."Gen. Prod. Posting Group" <> 'MATPRO' then exit("Sales Shipment Line".Quantity);
    end;

    local procedure BaseUom() BaseUom: Code[30]
    begin
        if "Sales Shipment Line"."Gen. Prod. Posting Group" <> 'MATPRO' then exit("Sales Shipment Line"."Unit of Measure Code");
    end;
}