pageextension 50226 "Get Receipt Lines Ext" extends "Get Receipt Lines"
{
    layout
    {
        addafter(VendorShptNo)
        {
            field("Nomor Container"; Rec."Nomor Container")
            {
                ApplicationArea = All;
            }
        }
    }
}