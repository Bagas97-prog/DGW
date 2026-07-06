pageextension 50217 "Shipment_Not_Invoice_IT" extends Shipment_Not_Invoice
{
    layout
    {
        addafter("Item Group Code")
        {
            field("Area"; Rec."Area")
            {
                ApplicationArea = All;
            }

        }
    }
}