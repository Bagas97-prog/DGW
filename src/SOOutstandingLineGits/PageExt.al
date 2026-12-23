pageextension 50218 SO_Outstanding_Lines_Ext extends SO_Outstanding_Lines
{
    layout
    {
        addafter(Status)
        {
            field("Planned Delivery Date"; Rec."Planned Delivery Date")
            {
                ApplicationArea = All;
            }
            field(GetApproveTime; GetApproveTime())
            {
                Caption = 'SO Approved Date';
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
    var
        CodeUnitIT: Codeunit "Codeunit IT";

    local procedure GetApproveTime(): Date
    var
        ApproveEntry: Record "Approval Entry";
    begin
        if Rec.Status = Enum::"Sales Document Status"::Released then begin
            ApproveEntry.Reset();
            ApproveEntry.SetRange("Document No.", Rec."Document No.");
            ApproveEntry.SetRange(Status, Enum::"Approval Status"::Approved);
            if ApproveEntry.FindLast() then
                exit(DT2Date(ApproveEntry."Last Date-Time Modified"));
            exit(0D);
        end;
        exit(0D);
    end;

    local procedure GetITDimension(DimCode: Code[50]): Code[50]
    var
        SOLine: Record "Sales Line";
        CodeUnitIT: Codeunit "Codeunit IT";
    begin
        SOLine.Reset();
        SOLine.SetRange("Document No.", Rec."Document No.");
        SOLine.SetRange("Line No.", Rec."Line No.");
        if SOLine.FindFirst() then
            exit(CodeUnitIT.GetDimensionSetEntry(DimCode, SOLine."Dimension Set ID"));
        exit('');
    end;
}