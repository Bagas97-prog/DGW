table 50201 "Bin Report"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }
        field(3; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            DataClassification = ToBeClassified;
        }
        field(4; "Bin Code"; Code[10])
        {
            Caption = 'Bin Code';
            DataClassification = ToBeClassified;
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(6; "Bin Type Code"; Code[10])
        {
            Caption = 'Bin Type Code';
            DataClassification = ToBeClassified;
        }
        field(7; "Warehouse Class Code"; Code[10])
        {
            Caption = 'Warehouse Class Code';
            DataClassification = ToBeClassified;
        }
        field(8; "Block Movement"; Option)
        {
            Caption = 'Block Movement';
            DataClassification = ToBeClassified;
            OptionMembers = " ","Inbound","Outbound","All";
        }
        field(9; "Min. Qty."; Decimal)
        {
            Caption = 'Min Qty.';
            DataClassification = ToBeClassified;
        }
        field(10; "Max. Qty."; Decimal)
        {
            Caption = 'Max. Qty.';
            DataClassification = ToBeClassified;
        }
        field(11; "Bin Ranking"; Integer)
        {
            Caption = 'Bin Ranking';
            DataClassification = ToBeClassified;
        }
        field(12; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(13; "Pick Qty."; Decimal)
        {
            Caption = 'Pick Qty.';
            DataClassification = ToBeClassified;
        }
        field(14; "Neg. Adjmt. Qty."; Decimal)
        {
            Caption = 'Neg. Adjmt. Qty.';
            DataClassification = ToBeClassified;
        }
        field(15; "Put-away Qty."; Decimal)
        {
            Caption = 'Put-away Qty.';
            DataClassification = ToBeClassified;
        }
        field(16; "Pos. Adjmt. Qty."; Decimal)
        {
            Caption = 'Pos. Adjmt. Qty.';
            DataClassification = ToBeClassified;
        }
        field(17; "Fixed"; Boolean)
        {
            Caption = 'Fixed';
            DataClassification = ToBeClassified;
        }
        field(18; "Cross-Dock Bin"; Boolean)
        {
            Caption = 'Cross-Dock Bin';
            DataClassification = ToBeClassified;
        }
        field(19; "Default"; Boolean)
        {
            Caption = 'Default';
            DataClassification = ToBeClassified;
        }
        field(20; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DataClassification = ToBeClassified;
        }
        field(21; "Pick Quantity (Base)"; Decimal)
        {
            Caption = 'Pick Quantity (Base)';
            DataClassification = ToBeClassified;
        }
        field(22; "Negative Adjmt. Qty. (Base)"; Decimal)
        {
            Caption = 'Negative Adjmt. Qty. (Base)';
            DataClassification = ToBeClassified;
        }
        field(23; "Put-away Quantity (Base)"; Decimal)
        {
            Caption = 'Put-away Quantity (Base)';
            DataClassification = ToBeClassified;
        }
        field(24; "Positive Adjmt. Qty. (Base)"; Decimal)
        {
            Caption = 'Positive Adjmt. Qty. (Base)';
            DataClassification = ToBeClassified;
        }
        field(25; "ATO Components Pick Qty."; Decimal)
        {
            Caption = 'ATO Components Pick Qty.';
            DataClassification = ToBeClassified;
        }
        field(26; "ATO Components Pick Qty (Base)"; Decimal)
        {
            Caption = 'ATO Components Pick Qty (Base)';
            DataClassification = ToBeClassified;
        }
        field(27; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
        }
        field(28; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DataClassification = ToBeClassified;
        }
        field(29; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
        }
        field(32; "Dedicated"; Boolean)
        {
            Caption = 'Dedicated';
            DataClassification = ToBeClassified;
        }
        // INI FIELD YANG GAADA DI TABLE BIN CONTENT
        field(35; "Available Qty. to Take"; Decimal)
        {
            Caption = 'Available Qty. to Take';
            DataClassification = ToBeClassified;
        }
        field(36; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
        field(37; "Lot Stock"; Decimal)
        {
            Caption = 'Lot Stock';
            DataClassification = ToBeClassified;
        }
        field(38; "Lot Date"; Date)
        {
            Caption = 'Lot Date';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}