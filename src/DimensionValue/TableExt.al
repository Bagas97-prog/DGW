tableextension 50213 "Dimension Value Ext" extends "Dimension Value"
{
    fields
    {
        field(50200; "Branch Phone No"; Text[30])
        {
            Caption = 'Branch Phone No';
            DataClassification = ToBeClassified;
        }
        field(50201; "Approver ID"; Text[30])
        {
            Caption = 'Approver ID';
            DataClassification = ToBeClassified;
            tableRelation = "User Setup"."User ID";
        }
    }

}