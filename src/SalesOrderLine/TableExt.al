tableextension 50214 "Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(50214; "Quantity SO"; Decimal)
        {
            Caption = 'Quantity SO';
            FieldClass = FlowField;
            // CalcFormula = Sum("Sales Line".Quantity where("Blanket Order No." = field("Document No."), "Blanket Order Line No." = field("Line No."), "Document Type" = const(Order)));
            CalcFormula = sum("Sales Line".Quantity where("Blanket Order No." = field("Document No."), "Blanket Order Line No." = field("Line No."), "Document Type" = const(Order)));
        }
        field(50215; "Selected BSO No."; Code[50])
        {
            Caption = 'Selected BSO No.';
            DataClassification = ToBeClassified;
        }
        field(50216; "Selected BSO Line No."; Integer)
        {
            Caption = 'Selected BSO Line No.';
            DataClassification = ToBeClassified;
        }
        field(50217; "Matpro Request No"; Code[30])
        {
            Caption = 'Matpro Request No';
            DataClassification = ToBeClassified;
        }
        field(50218; "Matpro Request Line No"; Integer)
        {
            Caption = 'Matpro Request Line No';
            DataClassification = ToBeClassified;
        }


    }

}