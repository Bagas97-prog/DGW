pageextension 50225 "Dimension Values Ext" extends "Dimension Values"
{
    layout
    {
        addafter("Dimension Value Type")
        {
            field("Branch Phone No"; Rec."Branch Phone No")
            {
                ApplicationArea = All;
                Visible = ShowMyField; // <-- pakai variable
            }
            field("Approver ID"; Rec."Approver ID")
            {
                ApplicationArea = All;
                Visible = ShowMyField2; // <-- pakai variable
            }
        }
    }

    var
        ShowMyField: Boolean;
        ShowMyField2: Boolean;

    trigger OnAfterGetRecord()
    begin
        ShowMyField := (Rec."Dimension Code" = 'A');
        ShowMyField2 := (Rec."Dimension Code" = 'CUSTGROUP');
    end;
}