tableextension 50202 "Warehouse Shipment Header Ext" extends "Warehouse Shipment Header"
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
            TableRelation = Expedisi;
            ValidateTableRelation = false;
        }
        field(50205; "Description"; Text[300])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(50206; "Opsi Jenis Kendaraan"; Code[50])
        {
            Caption = 'Jenis Kendaraan';
            DataClassification = ToBeClassified;
            TableRelation = "Jenis Kendaraan"."Jenis Kendaraan Code";
            ValidateTableRelation = false;
        }
        field(50207; "Contact"; Text[50])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }
        field(50208; "Phone No"; Text[50])
        {
            Caption = 'Phone No';
            DataClassification = ToBeClassified;
        }
        field(50209; "Shipment Type"; Option)
        {
            Caption = 'Shipment Type';
            DataClassification = ToBeClassified;
            OptionMembers = " ","Sales","Internal";
        }
        field(50210; "Customer No"; Code[50])
        {
            Caption = 'Customer No';
            DataClassification = ToBeClassified;
            TableRelation = Customer."No." where(Blocked = const("Customer Blocked"::" "));
        }
        field(50211; "Approval Status"; Option)
        {
            Caption = 'Approval Status';
            Editable = false;
            OptionCaption = 'Open,Pending Approval,Rejected,Approved';
            OptionMembers = Open,PendingApproval,Rejected,Approved;
        }
        field(50212; "Reject Notes"; Text[1000])
        {
            Caption = 'Reject Notes';
            DataClassification = ToBeClassified;
        }
        field(50213; "SO Customer Group"; Code[50])
        {
            Caption = 'SO Customer Group';
            DataClassification = ToBeClassified;
        }
    }
}