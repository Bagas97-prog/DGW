table 50210 "Report Sales Order Progress"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PK"; Integer)
        {
            Caption = 'PK';
            DataClassification = ToBeClassified;
        }
        field(2; "Customer No"; Code[30])
        {
            Caption = 'Customer No';
            DataClassification = ToBeClassified;
        }
        field(3; "Customer Name"; Text[200])
        {
            Caption = 'Customer Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Item No"; Code[30])
        {
            Caption = 'Item No';
            DataClassification = ToBeClassified;
        }
        field(5; "Description"; Text[300])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(6; "SO Number"; Code[30])
        {
            Caption = 'SO Number';
            DataClassification = ToBeClassified;
        }
        field(7; "SO Quantity"; Decimal)
        {
            Caption = 'SO Quantity';
            DataClassification = ToBeClassified;
        }
        field(8; "SO Value"; Decimal)
        {
            Caption = 'SO Value';
            DataClassification = ToBeClassified;
        }
        field(9; "DO Number"; Code[30])
        {
            Caption = 'DO Number';
            DataClassification = ToBeClassified;
        }
        field(10; "DO Quantity"; Decimal)
        {
            Caption = 'DO Quantity';
            DataClassification = ToBeClassified;
        }
        field(11; "Invoice Number"; Code[30])
        {
            Caption = 'Invoice Number';
            DataClassification = ToBeClassified;
        }
        field(12; "Invoice Quantity"; Decimal)
        {
            Caption = 'Invoice Quantity';
            DataClassification = ToBeClassified;
        }
        field(13; "Invoice Value"; Decimal)
        {
            Caption = 'Invoice Value';
            DataClassification = ToBeClassified;
        }
        field(14; "Invoice Discount %"; Decimal)
        {
            Caption = 'Invoice Discount %';
            DataClassification = ToBeClassified;
        }
        field(15; "Invoice Discount Amount"; Decimal)
        {
            Caption = 'Invoice Discount Amount';
            DataClassification = ToBeClassified;
        }
        field(16; "SO Line No."; Integer)
        {
            Caption = 'SO Line No.';
            DataClassification = ToBeClassified;
        }
        field(17; "Type"; Code[30])
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        // field(18; "Outstanding Invoice Value"; Decimal)
        // {
        //     Caption = 'Outstanding Invoice Value';
        //     DataClassification = ToBeClassified;
        // }
        // field(19; "Outstanding Invoice Quantity"; Decimal)
        // {
        //     Caption = 'Outstanding Invoice Quantity';
        //     DataClassification = ToBeClassified;
        // }
        // field(20; "Outstanding Shipment Quantity"; Decimal)
        // {
        //     Caption = 'Outstanding Shipment Quantity';
        //     DataClassification = ToBeClassified;
        // }
        // field(21; "Total Discount"; Decimal)
        // {
        //     Caption = 'Total Discount';
        //     DataClassification = ToBeClassified;
        // }
    }

    keys
    {
        key(PK; "PK")
        {
            Clustered = true;
        }
    }

}