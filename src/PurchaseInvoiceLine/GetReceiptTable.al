tableextension 50215 "Purch. Rcpt. Line" extends "Purch. Rcpt. Line"
{
    fields
    {
        field(50200; "Nomor Container"; text[250])
        {
            Caption = 'Nomor Container';
            FieldClass = FlowField;
            CalcFormula = lookup("Purch. Rcpt. Header"."Nomor Container" where("No." = field("Document No.")));
        }

    }

}