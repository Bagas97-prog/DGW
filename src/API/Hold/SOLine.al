page 50262 "API IT SO to Invoice Line DP"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'SOLines';

    EntityCaption = 'SO Line';
    EntitySetCaption = 'SO Lines';
    EntityName = 'SOLine';

    ODataKeyFields = SystemId;
    SourceTable = "Sales Line";

    Extensible = false;
    DelayedInsert = true;
    Permissions = tabledata "Sales Line" = R;
    SourceTableView = where("Document Type" = const("Sales Document Type"::Order), Type = const("Sales Line Type"::Item));
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'System Id';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'Sytem Modified At';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    Caption = 'Sytem Created At';
                }
                field("DocumentType"; Rec."Document Type")
                {
                    Caption = 'Document Type';
                }
                field("DocumentNo"; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field("SelltoCustomerNo"; Rec."Sell-to Customer No.")
                {
                    Caption = 'Customer No.';
                }

                field("ShortcutDimension1Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Region Code';
                }
                field("ShortcutDimension2Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Customer Group Code';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field("UnitPrice"; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                }
                field("QuantityShipped"; Rec."Quantity Shipped")
                {
                    Caption = 'Quantity Shipped';
                }
                field("QuantityInvoiced"; Rec."Quantity Invoiced")
                {
                    Caption = 'Quantity Invoiced';
                }
                field("OutstandingQuantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                }
                field("OutstandingAmount"; Rec."Outstanding Amount")
                {
                    ApplicationArea = All;
                }
                field(RegionCode; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("LocationCode"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("LineNo"; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("No"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("UnitOfMeasureCode"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("AmountIncludingVAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                }
                field("OutstandingAmountLCY"; Rec."Outstanding Amount (LCY)")
                {
                    ApplicationArea = All;
                }
                field("DiscLevel1"; Rec."Discount Level 1 (TOP) %")
                {
                    ApplicationArea = All;
                }
                field("DiscLevel2"; Rec."Disc. Level 2 (Additional) %")
                {
                    ApplicationArea = All;
                }
                field("DiscLevel3"; Rec."Disc. Level 3 (Disc. Group) %")
                {
                    ApplicationArea = All;
                }
                field("DiscLevel4"; Rec."Disc. Level 4 (Mat. Pro.) Amt")
                {
                    ApplicationArea = All;
                }
                field("DiscLevel5"; Rec."Disc. Level 5 (Amount)")
                {
                    ApplicationArea = All;
                }
                field("GenBusPostingGroup"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("GenProdPostingGroup"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(CustomerGroupCode; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("DimensionSetID"; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                }
                field("PlannedDeliveryDate"; Rec."Planned Delivery Date")
                {
                    ApplicationArea = All;
                }
                field("CompletelyShipped"; Rec."Completely Shipped")
                {
                    ApplicationArea = All;
                }
                field("IsClosedSO"; Rec."Is Closed SO")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("LineDiscountAmount"; Rec."Line Discount Amount")
                {
                    ApplicationArea = All;
                }
                field("VATProdPostingGroup"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("PostingDate"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("ShipmentDate"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("PlannedShipmentDate"; Rec."Planned Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("LineDiscount"; Rec."Line Discount %")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}