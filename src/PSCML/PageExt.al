pageextension 50231 PostedSalesCreditMemoLines_Ext extends Posted_Sales_CreditMemo_Lines
{
    layout
    {
        addafter("Unit of Measure Code")
        {
            field("Item Group"; GetItemGroup(Rec."Item No.", Rec.Type))
            {
                ApplicationArea = All;
            }
        }
    }
    local procedure GetItemGroup(ItemNo: Code[50]; Type: Enum "Sales Line Type"): Text[100]
    var
        DefDim: Record "Default Dimension";
    begin
        if Type <> "Sales Line Type"::Item then
            exit('');
        if DefDim.Get(27, ItemNo, 'ITEMGROUP') then
            exit(DefDim."Dimension Value Code");
        exit('');
    end;
}