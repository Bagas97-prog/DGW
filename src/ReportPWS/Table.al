table 50206 "Shipment Report"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PK"; Integer)
        {
            Caption = 'PK';
            DataClassification = ToBeClassified;
        }
        field(2; "No."; code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = ToBeClassified;
        }
        field(4; "Whse. Shipment No."; Code[20])
        {
            Caption = 'Whse. Shipment No.';
            DataClassification = ToBeClassified;
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(6; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(7; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(8; "Unit of Measure Code"; code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
        }
        field(9; "Assigned User ID"; code[50])
        {
            Caption = 'Assigned User ID';
            DataClassification = ToBeClassified;
        }
        field(10; "No. Series"; code[20])
        {
            Caption = 'No. Series';
            DataClassification = ToBeClassified;
        }
        field(11; "Vehicle No."; Code[50])
        {
            Caption = 'Vehicle No.';
            DataClassification = ToBeClassified;
        }
        field(12; "Container Name"; Code[50])
        {
            Caption = 'Container Name';
            DataClassification = ToBeClassified;
        }


    }

    keys
    {
        key(PK; "PK")
        {
            Clustered = true;
        }
    }

}