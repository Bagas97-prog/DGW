table 50207 "DO Report"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PK"; Integer)
        {
            Caption = 'PK';
            DataClassification = ToBeClassified;
        }
        field(2; "Shipment Posting Date"; Date)
        {
            Caption = 'Shipment Posting Date';
            DataClassification = ToBeClassified;
        }
        field(3; "Sell-To Customer Name"; Text[200])
        {
            Caption = 'Sell-To Customer Name';
            DataClassification = ToBeClassified;
        }
        field(4; "External Document No."; Code[35])
        {
            Caption = 'External Document No.';
            DataClassification = ToBeClassified;
        }
        field(5; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(6; "Quantity PO L/Kg"; Decimal)
        {
            Caption = 'Quantity PO L/Kg';
            DataClassification = ToBeClassified;
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }
        field(8; "Invoice No"; Code[50])
        {
            Caption = 'Invoice No';
            DataClassification = ToBeClassified;
        }
        field(9; "Shipment No (DO/WS)"; Code[50])
        {
            Caption = 'Shipment No (DO/WS)';
            DataClassification = ToBeClassified;
        }
        field(10; "Jenis Transportasi"; Code[50])
        {
            Caption = 'Jenis Transportasi';
            DataClassification = ToBeClassified;
        }
        field(11; "No-Pol-Ctn"; Code[20])
        {
            Caption = 'No-Pol-Ctn';
            DataClassification = ToBeClassified;
        }
        field(12; "Expedisi"; Code[100])
        {
            Caption = 'Expedisi';
            DataClassification = ToBeClassified;
        }
        field(13; "Global Dimension 1"; Code[20])
        {
            Caption = 'Global Dimension 1';
            DataClassification = ToBeClassified;
        }
        field(14; "Global Dimension 2"; Code[20])
        {
            Caption = 'Global Dimension 1';
            DataClassification = ToBeClassified;
        }
        field(15; "Parent Customer Name"; Text[200])
        {
            Caption = 'Parent Customer Name';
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