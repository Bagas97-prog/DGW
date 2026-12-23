pageextension 50219 Posted_Sales_Invoice_Lines_Ext extends Posted_Sales_Invoice_Lines
{
    layout
    {
        addafter("VAT Prod. Posting Group")
        {
            field("Area"; Rec."Area")
            {
                ApplicationArea = All;
            }
            field(GetApproveTime2; GetApproveTime())
            {
                Caption = 'SO Approved Date';
                ApplicationArea = All;
            }
            field(TempoDate; TempoDate)
            {
                Caption = 'Tempo Date';
                ApplicationArea = All;
            }
            field(TempoType; TempoType)
            {
                Caption = 'Tempo Type';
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
    local procedure GetApproveTime(): Date
    var
        ApproveEntry: Record "Approval Entry";
    begin
        ApproveEntry.Reset();
        ApproveEntry.SetRange("Document No.", Rec."Order No.");
        ApproveEntry.SetRange(Status, Enum::"Approval Status"::Approved);
        if ApproveEntry.FindLast() then
            exit(DT2Date(ApproveEntry."Last Date-Time Modified"));
        exit(0D);
    end;

    local procedure GetITDimension(DimCode: Code[50]): Code[50]
    var
        SILine: Record "Sales Invoice Line";
        CodeUnitIT: Codeunit "Codeunit IT";
    begin
        SILine.Reset();
        SILine.SetRange("Document No.", Rec."Document No.");
        SILine.SetRange("Line No.", Rec."Line No.");
        if SILine.FindFirst() then
            exit(CodeUnitIT.GetDimensionSetEntry(DimCode, SILine."Dimension Set ID"));
        exit('');
    end;

    var
        TempoDate: Date;
        TempoType: Code[30];

    trigger OnAfterGetRecord()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        if SalesInvoiceHeader.get(Rec."Document No.") then begin
            TempoDate := SalesInvoiceHeader."Tempo Date";
            TempoType := SalesInvoiceHeader."Tempo Type";
        end
        else begin
            TempoDate := 0D;
            TempoType := '';
        end;
    end;
}