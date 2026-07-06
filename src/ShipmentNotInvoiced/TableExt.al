tableextension 50209 "Shipment_Not_Invoice_IT" extends Shipment_Not_Invoice
{
    fields
    {
        field(50200; "Area"; Code[10])
        {
            Caption = 'Area';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Area" where("No." = field("Order No.")));
        }

    }

}