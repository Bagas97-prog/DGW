tableextension 50218 "Sales Invoice Header" extends "Sales Invoice Header"
{
    fields
    {
        field(50208; "Tempo Date"; Date)
        {
            Caption = 'Tempo Date';
            DataClassification = ToBeClassified;
        }
        field(50209; "Tempo Type"; Code[30])
        {
            Caption = 'Tempo Type';
            fieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Tempo Type" where("No." = field("Order No.")));
        }
    }
}