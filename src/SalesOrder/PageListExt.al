pageextension 50227 "Sales Order List Extension" extends "Sales Order List"
{
    layout
    {
        addafter(Amount)
        {
            // field("Ship-to Address"; Rec."Ship-to Address")
            // {
            //     ApplicationArea = All;
            //     Visible = false;
            // }
            // field("Ship-to Address 2"; Rec."Ship-to Address 2")
            // {
            //     ApplicationArea = All;
            //     Visible = false;
            // }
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
            ApproveEntry.SetRange("Document No.", Rec."No.");
            ApproveEntry.SetRange(Status, Enum::"Approval Status"::Approved);
            if ApproveEntry.FindLast() then
                exit(DT2Date(ApproveEntry."Last Date-Time Modified"));
            exit(0D);
        end;
        exit(0D);
    end;

}