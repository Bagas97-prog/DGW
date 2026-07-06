tableextension 50211 Posted_Sales_invoice_Lines_Ext extends Posted_Sales_invoice_Lines
{
    fields
    {
        field(50200; "Area"; Code[10])
        {
            Caption = 'Area';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Invoice Line"."Area" where("Document No." = field("Document No."), "Line No." = field("Line No.")));
        }

    }

}