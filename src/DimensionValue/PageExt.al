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
        }
    }

    var
        ShowMyField: Boolean;

    trigger OnAfterGetRecord()
    begin
        ShowMyField := (Rec."Dimension Code" = 'A');
    end;
}