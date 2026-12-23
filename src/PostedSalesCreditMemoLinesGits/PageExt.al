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
            field(ItemGroup; GetITDimension('ITEMGROUP'))
            {
                Caption = 'Item Group';
                ApplicationArea = All;
            }
            field(ProductGroup; GetITDimension('PRODUCT'))
            {
                Caption = 'Product Group';
                ApplicationArea = All;
            }
            field(BahanAktif; GetITDimension('BAHANAKTIF'))
            {
                Caption = 'Bahan Aktif';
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

    local procedure GetITDimension(DimCode: Code[50]): Code[50]
    var
        CodeUnitIT: Codeunit "Codeunit IT";
        PSCMLine: Record "Sales Cr.Memo Line";
    begin
        PSCMLine.Reset();
        PSCMLine.SetRange("Document No.", Rec."Document No.");
        PSCMLine.SetRange("Line No.", Rec."Line No.");
        if PSCMLine.FindFirst() then
            exit(CodeUnitIT.GetDimensionSetEntry(DimCode, PSCMLine."Dimension Set ID"));
        exit('');
    end;
}