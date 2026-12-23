tableextension 50205 "Sales Shipment Header Ext" extends "Sales Shipment Header"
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
        field(50206; "Invoiced Expedisi"; Boolean)
        {
            Caption = 'Invoiced Expedisi';
            DataClassification = ToBeClassified;
        }
        field(50207; "Tempo Type"; Code[30])
        {
            Caption = 'Tempo Type';
            DataClassification = ToBeClassified;
        }
    }

}