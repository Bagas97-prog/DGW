pageextension 50221 "Blanket Sales Order Sub Ext" extends "Blanket Sales Order Subform"
{
    layout
    {
        addbefore("Qty. to Ship")
        {
            field("Quantity SO"; Rec."Quantity SO")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }

}