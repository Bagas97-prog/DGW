pageextension 50234 Received_Not_Invoice_Ext extends Received_Not_Invoice
{
    layout
    {
        addafter("Location Code")
        {
            field("Quantity Invoiced"; Rec."Quantity Invoiced")
            {
                ApplicationArea = All;
            }
        }
    }
}