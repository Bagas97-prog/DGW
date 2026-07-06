page 50266 "API Item"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'Item';

    EntityCaption = 'Item';
    EntitySetCaption = 'Item';
    EntityName = 'Item';

    ODataKeyFields = "No.";
    SourceTable = "Item";

    Extensible = false;
    DelayedInsert = true;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("SearchDescription"; Rec."Search Description")
                {
                    ApplicationArea = All;
                }
                field("BaseUnitofMeasure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field("InventoryPostingGroup"; Rec."Inventory Posting Group")
                {
                    ApplicationArea = All;
                }
                field("PriceProfitCalculation"; Rec."Price/Profit Calculation")
                {
                    ApplicationArea = All;
                }
                field("CostingMethod"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                }
                field("LastDateTimeModified"; Rec."Last DateTime Modified")
                {
                    ApplicationArea = All;
                }
                field("LastDateModified"; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                }
                field("LastTimeModified"; Rec."Last Time Modified")
                {
                    ApplicationArea = All;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                }
                field("NetInvoicedQty"; Rec."Net Invoiced Qty.")
                {
                    ApplicationArea = All;
                }
                field("NetChange"; Rec."Net Change")
                {
                    ApplicationArea = All;
                }
                field("SalesQty"; Rec."Sales (Qty.)")
                {
                    ApplicationArea = All;
                }
                field("GenProdPostingGroup"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("QtyinTransit"; Rec."Qty. in Transit")
                {
                    ApplicationArea = All;
                }
                field("TransOrdReceiptQty"; Rec."Trans. Ord. Receipt (Qty.)")
                {
                    ApplicationArea = All;
                }
                field("TransOrdShipmentQty"; Rec."Trans. Ord. Shipment (Qty.)")
                {
                    ApplicationArea = All;
                }
                field("QtyAssignedtoship"; Rec."Qty. Assigned to ship")
                {
                    ApplicationArea = All;
                }
                field("QtyPicked"; Rec."Qty. Picked")
                {
                    ApplicationArea = All;
                }
                field("QtyonPurchReturn"; Rec."Qty. on Purch. Return")
                {
                    ApplicationArea = All;
                }
                field("QtyonSalesReturn"; Rec."Qty. on Sales Return")
                {
                    ApplicationArea = All;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field("UnitCost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                }
                field("LastDirectCost"; Rec."Last Direct Cost")
                {
                    ApplicationArea = All;
                }
                field("PurchasesQty"; Rec."Purchases (Qty.)")
                {
                    ApplicationArea = All;
                }
                field("PurchasesLCY"; Rec."Purchases (LCY)")
                {
                    ApplicationArea = All;
                }
                field("PositiveAdjmtLCY"; Rec."Positive Adjmt. (LCY)")
                {
                    ApplicationArea = All;
                }
                field("NegativeAdjmtLCY"; Rec."Negative Adjmt. (LCY)")
                {
                    ApplicationArea = All;
                }
                field("COGSLCY"; Rec."COGS (LCY)")
                {
                    ApplicationArea = All;
                }
                field("SalesLCY"; Rec."Sales (LCY)")
                {
                    ApplicationArea = All;
                }
                field("PositiveAdjmtQty"; Rec."Positive Adjmt. (Qty.)")
                {
                    ApplicationArea = All;
                }
                field("NegativeAdjmtQty"; Rec."Negative Adjmt. (Qty.)")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}