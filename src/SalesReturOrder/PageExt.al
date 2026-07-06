pageextension 50214 "Sales Return Order Ext" extends "Sales Return Order"
{
    layout
    {
        addafter("External Document No.")
        {
            field("GenBus_Posting Group"; Rec."Gen. Bus. Posting Group")
            {
                ApplicationArea = All;
            }
        }
    }
}