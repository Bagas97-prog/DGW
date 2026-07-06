page 50260 "API SI Line DP"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'SILines';

    EntityCaption = 'SI Line';
    EntitySetCaption = 'SI Lines';
    EntityName = 'SILine';

    ODataKeyFields = SystemId;
    SourceTable = "Sales Invoice Line";

    Extensible = false;
    DelayedInsert = true;
    Permissions = tabledata "Sales Invoice Line" = R;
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
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field("PostingDate"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("SelltoCustomerName"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("UnitPrice"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("ShortcutDimension1Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("ShortcutDimension2Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("LocationCode"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("DocumentNo"; Rec."Document No.")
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
                field("TransactionType"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field("TransactionSpecification"; Rec."Transaction Specification")
                {
                    ApplicationArea = All;
                }
                field("OrderNo"; Rec."Order No.")
                {
                    ApplicationArea = All;
                }
                field("ShipmentNo"; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                }
                field("ShipmentDate"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("SelltoCustomerNo"; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("BilltoCustomerNo"; Rec."Bill-to Customer No.")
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
                field("ItemNo"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("UnitofMeasureCode"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("LineDiscountAmount"; Rec."Line Discount Amount")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("AmountIncludingVAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                }
                field("LineAmount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                }
                field("VATProdPostingGroup"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Area"; Rec."Area")
                {
                    ApplicationArea = All;
                }
                field("UnitCostLCY"; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                }
                field("VATPercent"; Rec."VAT %")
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
                field("DiscLevel5"; Rec."Discount Level 5 (Amount)")
                {
                    ApplicationArea = All;
                }
                field("LineDiscountPercent"; Rec."Line Discount %")
                {
                    ApplicationArea = All;
                }
                field("UnitCost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                }
                field("JobContractEntryNo"; Rec."Job Contract Entry No.")
                {
                    ApplicationArea = All;
                }
                field("DimensionSetID"; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}