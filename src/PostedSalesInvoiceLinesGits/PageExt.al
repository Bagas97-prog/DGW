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
}