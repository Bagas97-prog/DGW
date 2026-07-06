page 50259 "API IT DO Line DP"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'DOLines';

    EntityCaption = 'DO Line';
    EntitySetCaption = 'DO Lines';
    EntityName = 'DOLine';

    ODataKeyFields = SystemId;
    SourceTable = "Sales Shipment Line";

    Extensible = false;
    DelayedInsert = true;
    Permissions = tabledata "Sales Shipment Line" = R;
    SourceTableView = where("Order No." = filter(<> ''));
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
                field("DocumentNo"; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field("NoSO"; Rec."Order No.")
                {
                    Caption = 'No SO';
                }
                field("PostingDate"; Rec."Posting Date")
                {
                    ApplicationArea = All;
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
                field("QuantityInvoiced"; Rec."Quantity Invoiced")
                {
                    Caption = 'Quantity Invoiced';
                }
                field("QtyShippedNotInvoiced"; Rec."Qty. Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                }
                field(RegionCode; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("UnitCost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                }
                field("LocationCode"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("OrderNo"; Rec."Order No.")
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
                field("GenBusPostingGroup"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("GenProdPostingGroup"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("DimensionSetID"; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                }
                field("Area"; Rec.Area)
                {
                    ApplicationArea = All;
                }
                field("LineNo"; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}