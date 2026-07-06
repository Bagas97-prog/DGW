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
        }
    }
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
}