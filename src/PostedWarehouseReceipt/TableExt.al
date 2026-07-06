tableextension 50217 "Posted Whse Receipt Header Ext" extends "Posted Whse. Receipt Header"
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