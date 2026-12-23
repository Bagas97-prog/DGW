pageextension 50217 "Shipment_Not_Invoice_IT" extends Shipment_Not_Invoice
{
    layout
    {
        modify("Item Group Code")
        {
            visible = false;
        }
        addafter("Global Dimension 2 Code")
        {
            field("Area"; Rec."Area")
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
    local procedure GetITDimension(DimCode: Code[50]): Code[50]
    var
        DOLine: Record "Sales Shipment Line";
        CodeUnitIT: Codeunit "Codeunit IT";
    begin
        DOLine.Reset();
        DOLine.SetRange("Document No.", Rec."Document No.");
        DOLine.SetRange("Line No.", Rec."Line No.");
        if DOLine.FindFirst() then
            exit(CodeUnitIT.GetDimensionSetEntry(DimCode, DOLine."Dimension Set ID"));
        exit('');
    end;
}