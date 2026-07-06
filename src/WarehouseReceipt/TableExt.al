tableextension 50216 "Warehouse Receipt Header Ext" extends "Warehouse Receipt Header"
{
    fields
    {
        field(50200; "Contact"; text[50])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }
        field(50201; "Phone No"; Text[50])
        {
            Caption = 'Phone No';
            DataClassification = ToBeClassified;
        }

    }

}