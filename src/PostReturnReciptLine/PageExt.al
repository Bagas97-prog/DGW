pageextension 50238 "Post Return Receipt Sub Ext" extends "Posted Return Receipt Subform"
{
    layout
    {
        addafter(Description)
        {
            field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
            {
                ApplicationArea = All;
            }
        }
    }
}