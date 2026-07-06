pageextension 50206 "Blanket Sales Order Ext" extends "Blanket Sales Order"
{
    layout
    {
        addafter("Sell-to Customer No.")
        {
            field("Parent Cust"; Rec."Parent Cust")
            {
                Caption = 'Parent Customer Code';
                ApplicationArea = All;
            }
            field("Parent Cust Name"; Rec."Parent Cust Name")
            {
                Caption = 'Parent Customer Name';
                ApplicationArea = All;
            }

        }
    }

}