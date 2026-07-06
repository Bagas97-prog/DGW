pageextension 50220 "Outstd. PO Subcont Lines Ext" extends "Outstd. PO Subcont Lines"
{
    layout
    {
        addafter(UOM)
        {
            field("Price Jasa"; Rec."Price Jasa")
            {
                ApplicationArea = All;
            }
            field("Price Pack. Mat"; Rec."Price Pack. Mat")
            {
                ApplicationArea = All;
            }
        }
    }
}