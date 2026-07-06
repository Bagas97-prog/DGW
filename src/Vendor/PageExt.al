pageextension 50210 "Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addafter("Company Size Code")
        {
            field(Expedisi; Rec."Expedisi.")
            {
                ApplicationArea = All;
            }

        }
    }
}