page 50207 "Bin Report"
{
    Caption = 'Bin Report';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Bin Report";
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(Control)
            {
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(Default; Rec.Default)
                {
                    ApplicationArea = All;
                }
                field(Dedicated; Rec.Dedicated)
                {
                    ApplicationArea = All;
                }
                field("Warehouse Class Code"; Rec."Warehouse Class Code")
                {
                    ApplicationArea = All;
                }
                field("Bin Type Code"; Rec."Bin Type Code")
                {
                    ApplicationArea = All;
                }
                field("Bin Ranking"; Rec."Bin Ranking")
                {
                    ApplicationArea = All;
                }
                field("Block Movement"; Rec."Block Movement")
                {
                    ApplicationArea = All;
                }
                field("Min Qty."; Rec."Min. Qty.")
                {
                    ApplicationArea = All;
                }
                field("Max. Qty."; Rec."Max. Qty.")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                }
                field("Pick Quantity (Base)"; Rec."Pick Quantity (Base)")
                {
                    ApplicationArea = All;
                }
                field("ATO Components Pick Qty (Base)"; Rec."ATO Components Pick Qty (Base)")
                {
                    ApplicationArea = All;
                }
                field("Negative Adjmt. Qty. (Base)"; Rec."Negative Adjmt. Qty. (Base)")
                {
                    ApplicationArea = All;
                }
                field("Put-away Quantity (Base)"; Rec."Put-away Quantity (Base)")
                {
                    ApplicationArea = All;
                }
                field("Positive Adjmt. Qty. (Base)"; Rec."Positive Adjmt. Qty. (Base)")
                {
                    ApplicationArea = All;
                }
                field("Available Qty. to Take"; Rec."Available Qty. to Take")
                {
                    ApplicationArea = All;
                }
                field(Fixed; Rec.Fixed)
                {
                    ApplicationArea = All;
                }
                field("Cross-Dock Bin"; Rec."Cross-Dock Bin")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Lot Stock"; Rec."Lot Stock")
                {
                    ApplicationArea = All;
                }
                field("Lot Date"; Rec."Lot Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Message('ok');
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        CUBinReport.Run();
    end;

    var
        CUBinReport: Codeunit "Bin Report";
}