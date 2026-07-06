tableextension 50212 "Outsd. PO. Subcont Lines Ext" extends "Outsd. PO. Subcont Lines"
{
    fields
    {
        field(50200; "Price Jasa"; Decimal)
        {
            Caption = 'Price Jasa';
            FieldClass = FlowField;
            CalcFormula = lookup("PO Subcont. FG"."Price Jasa" where("Item No." = field("Item No."), "Document No." = field("Document No.")));
        }
        field(50201; "Price Pack. Mat"; Decimal)
        {
            Caption = 'Price Pack. Mat';
            FieldClass = FlowField;
            CalcFormula = lookup("PO Subcont. FG"."Price Pack. Mat." where("Item No." = field("Item No."), "Document No." = field("Document No.")));
        }

    }

}