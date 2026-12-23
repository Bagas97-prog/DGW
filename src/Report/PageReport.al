page 50289 "ConsumProductionOrderReport"
{
    Caption = 'Consumption Production Order Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Value Entry";
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    SourceTableView = sorting("Document No.") order(ascending) where("Item Ledger Entry Type" = const(Consumption), "Source Code" = filter('CONSUMPJNL'));

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; LotNo)
                {
                    ApplicationArea = All;
                }
                field("Item Consumt"; ItemConsumt)
                {
                    Caption = 'Item Consumt';
                    ApplicationArea = All;
                }
                field("Quantity Consumpt"; Rec."Item Ledger Entry Quantity")
                {
                    caption = 'Quantity Consumpt';
                    ApplicationArea = All;
                }
                field("Item Output"; ItemOutput)
                {
                    ApplicationArea = All;
                }
                field("Quantity Output"; QuantityOutput)
                {
                    ApplicationArea = All;
                }
                field("Unit Cost"; Rec."Cost per Unit")
                {
                    ApplicationArea = All;
                }
                field("Cost Amount"; Rec."Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        ItemOutput: text[250];
        ItemConsumt: text[250];
        QuantityOutput: Decimal;
        LotNo: code[50];
        ILE: Record "Item Ledger Entry";
        Item: Record Item;

    trigger OnAfterGetRecord()
    begin
        ItemOutput := '';
        ItemConsumt := '';
        LotNo := '';
        QuantityOutput := 0;
        ILE.Reset();
        ILE.SetRange("Document No.", Rec."Document No.");
        ILE.SetRange("Entry Type", ILE."Entry Type"::Output);
        if ILE.FindFirst() then begin
            ItemOutput := ILE.Description;
            QuantityOutput := ILE."Quantity";
        end;
        if Item.Get(Rec."Item No.") then
            ItemConsumt := Item.Description;
        ILE.Reset();
        ILE.Get(Rec."Item Ledger Entry No.");
        LotNo := ILE."Lot No.";
    end;
}