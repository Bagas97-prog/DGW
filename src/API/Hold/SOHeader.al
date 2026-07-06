page 50261 "API IT SO to Invoice Header DP"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'SOHeader';

    EntityCaption = 'SO Header';
    EntitySetCaption = 'SO Header';
    EntityName = 'SOHeader';

    ODataKeyFields = SystemId;
    SourceTable = "Sales Header";

    Extensible = false;
    DelayedInsert = true;
    SourceTableView = where("Document Type" = const("Sales Document Type"::Order));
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
                    Caption = 'Sytem Created At';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'Sytem Modified At';
                }
                field("No"; Rec."No.")
                {
                    Caption = 'Document No';
                }
                field("PostingDate"; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field("CustomerName"; Rec."Sell-to Customer Name")
                {
                    Caption = 'Customer Name';
                }
                field("NoPO"; Rec."External Document No.")
                {
                    Caption = 'No PO';
                }
                field("TanggalPO"; Rec."Order Date")
                {
                    Caption = 'Tanggal PO';
                }
                field("ShipmentDate"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("ExternalDocumentNo"; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field("SellToCustomerNo"; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("SellToCustomerName"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field("SellToAddress"; Rec."Sell-to Address")
                {
                    ApplicationArea = All;
                }
                field("SellToAddress2"; Rec."Sell-to Address 2")
                {
                    ApplicationArea = All;
                }
                field("BillToCustomerNo"; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("BillToName"; Rec."Bill-to Name")
                {
                    ApplicationArea = All;
                }
                field("BillToAddress"; Rec."Bill-to Address")
                {
                    ApplicationArea = All;
                }
                field("BillToAddress2"; Rec."Bill-to Address 2")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}