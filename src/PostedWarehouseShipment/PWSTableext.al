tableextension 50204 "Post Whse. Shipment Header Ext" extends "Posted Whse. Shipment Header"
{
    fields
    {
        field(50200; "Remark"; Text[300])
        {
            Caption = 'Remark';
            DataClassification = ToBeClassified;
        }
        field(50201; "Vehicle no"; Code[50])
        {
            Caption = 'Vehicle No.';
            DataClassification = ToBeClassified;
        }
        field(50202; "Container no"; Code[50])
        {
            Caption = 'Container No';
            DataClassification = ToBeClassified;
        }
        field(50203; "jenis Kendaraan"; Code[50])
        {
            Caption = 'Jenis Kendaraan';
            DataClassification = ToBeClassified;
        }
        field(50204; "Expedisi"; code[100])
        {
            Caption = 'Expedisi';
            DataClassification = ToBeClassified;
        }
        field(50205; "Description"; Text[300])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(50206; "Contact"; Text[50])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }
        field(50207; "Phone No"; Text[50])
        {
            Caption = 'Phone No';
            DataClassification = ToBeClassified;
        }
    }

}