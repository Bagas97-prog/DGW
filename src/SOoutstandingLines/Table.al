table 50202 "SO Outstanding Lines"
{
    DataClassification = ToBeClassified;

    fields
    {

        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No';
            DataClassification = ToBeClassified;
        }

        field(2; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }

        field(3; "Sell-to Customer Name"; Text[250])
        {
            Caption = 'Sell-to Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Sell-to Customer Name" where("No." = field("Document No.")));
        }

        field(4; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }

        field(5; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DataClassification = ToBeClassified;
        }

        field(6; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = ToBeClassified;
        }

        field(7; "Outstanding Amount"; Decimal)
        {
            Caption = 'Outstanding Amount';
            DataClassification = ToBeClassified;
        }

        field(8; "Global Dimension 1 Code"; Code[30])
        {
            Caption = 'Global Dimension 1 Code';
            DataClassification = ToBeClassified;
        }

        field(9; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }

        field(10; "Document No."; Code[30])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }

        field(11; "Order Date"; Date)
        {
            Caption = 'Order Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Order Date" where("No." = field("Document No.")));
        }

        field(12; "External Doc No."; Code[80])
        {
            Caption = 'External Doc No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."External Document No." where("No." = field("Document No.")));
        }

        field(13; "Sell-to Customer No."; Code[30])
        {
            Caption = 'Sell-to Customer No.';
            DataClassification = ToBeClassified;
        }

        field(14; "Bill-to Customer No."; Code[30])
        {
            Caption = 'Bill-to Customer No.';
            DataClassification = ToBeClassified;
        }

        field(15; "Bill-to Customer Name"; Text[250])
        {
            Caption = 'Bill-to Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Bill-to Name" where("No." = field("Document No.")));
        }

        field(16; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }

        field(17; "Type"; Enum "Sales Line Type")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }

        field(18; "Item No."; Code[30])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }

        field(19; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }

        field(20; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
        }

        field(21; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
            DataClassification = ToBeClassified;
        }

        field(22; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }

        field(23; "Amount Including VAT"; Decimal)
        {
            Caption = 'Amount Including VAT';
            DataClassification = ToBeClassified;
        }

        field(24; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            DataClassification = ToBeClassified;
        }

        field(25; "Outstanding Amount (LCY)"; Decimal)
        {
            Caption = 'Outstanding Amount (LCY)';
            DataClassification = ToBeClassified;
        }

        field(26; "Quantity Shipped"; Decimal)
        {
            Caption = 'Quantity Shipped';
            FieldClass = FlowField;
            CalcFormula = sum("Sales Shipment Line".Quantity where("Order No." = field("Document No."), "Order Line No." = field("Line No.")));
        }

        field(27; "Quantity Invoiced"; Decimal)
        {
            Caption = 'Quantity Invoiced';
            FieldClass = FlowField;
            CalcFormula = sum("Sales invoice Line".Quantity where("Order No." = field("Document No."), "Order Line No." = field("Line No.")));
        }

        field(28; "VAT Prod. Posting Group"; Code[10])
        {
            Caption = 'VAT Prod. Posting Group';
            DataClassification = ToBeClassified;
        }

        field(39; "Region Name"; Text[250])
        {
            Caption = 'Region Name';
            DataClassification = ToBeClassified;
        }

        field(30; "Gen. Bus. Posting Group"; Code[10])
        {
            Caption = 'Gen. Bus. Posting Group';
            DataClassification = ToBeClassified;
        }

        field(31; "Gen. Prod. Posting Group"; Code[10])
        {
            Caption = 'Gen. Prod. Posting Group';
            DataClassification = ToBeClassified;
        }

        field(32; "Global Dimension Code 2"; Code[30])
        {
            Caption = 'Global Dimension Code 2';
            DataClassification = ToBeClassified;
        }

        field(33; "ItemGroup Code"; Code[30])
        {
            Caption = 'ItemGroup Code';
            DataClassification = ToBeClassified;
        }

        field(34; "Status"; Enum "Sales Document Status")
        {
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header".Status where("No." = field("Document No.")));
        }
        field(35; "Parent Customer Name"; Text[250])
        {
            Caption = 'Parent Customer Name';
            FieldClass = FlowField;
            TableRelation = Customer."Parent Cust Name";
            CalcFormula = lookup(Customer."Parent Cust Name" where("No." = field("Sell-to Customer No.")));
        }
        field(36; "Planned Delivery Date"; Date)
        {
            Caption = 'Planned Delivery Date';
            DataClassification = ToBeClassified;
        }
        field(37; "Notes"; Text[300])
        {
            Caption = 'Notes';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header".Notes where("No." = field("Document No.")));
        }
        field(38; "Area"; Code[10])
        {
            Caption = 'Area';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header".Area where("No." = field("Document No.")));
        }
        field(29; "Ship-to Address"; Text[100])
        {
            Caption = 'Ship-to Address';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Ship-to Address" where("No." = field("Document No.")));
        }
        field(40; "Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Ship-to Address 2" where("No." = field("Document No.")));
        }
        field(41; "Ship-to Contact"; Text[100])
        {
            Caption = 'Ship-to Contact';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Ship-to Contact" where("No." = field("Document No.")));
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