pageextension 50211 "Posted Sales invoice Lines Ext" extends "Posted Sales Invoice Lines"
{
    layout
    {
        addafter("Line Discount %")
        {
            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
            }

        }
    }
}