pageextension 50200 "WH Receipt Line" extends "Whse. Receipt Subform"
{
    layout
    {
        addafter("Due Date")
        {
            field("Starting Date"; Rec."Starting Date")
            {
                Caption = 'Starting Date';
                ApplicationArea = All;
            }
        }
    }
}
