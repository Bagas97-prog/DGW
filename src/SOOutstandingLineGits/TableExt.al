tableextension 50210 SO_Outstanding_Lines_Ext extends SO_Outstanding_Lines
{
    fields
    {
        field(50200; "Planned Delivery Date"; Date)
        {
            Caption = 'Planned Delivery Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Line"."Planned Delivery Date"
        where("Document No." = field("Document No."),
              "Line No." = field("Line No."),
              "Document Type" = const(Order)));
        }

    }

}