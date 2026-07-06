pageextension 50203 "Customer Card Extension" extends "Customer Card"
{
    layout
    {
        addbefore("IC Partner Code")
        {
            field("Parent Cust"; Rec."Parent Cust")
            {
                ApplicationArea = All;
            }
            field("Parent Cust Name"; Rec."Parent Cust Name")
            {
                Editable = false;
                ApplicationArea = All;
            }
        }
    }
}