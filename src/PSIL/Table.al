table 50203 "PSIL"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Invoice Posting Date"; date)
        {
            Caption = 'Invoice Posting Date';
            DataClassification = ToBeClassified;
        }
        field(3; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(4; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(5; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
        }
        field(6; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = ToBeClassified;
        }
        field(7; "Document No."; Code[30])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(8; "Item No."; Code[30])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(9; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(10; "Cost Amount Actual (LCY)"; Decimal)
        {
            Caption = 'Cost Amount Actual (LCY)';
            FieldClass = FlowField;
            CalcFormula = lookup("Value Entry"."Cost Amount (Expected)" where("Document No." = field("Document No."), "Document Line No." = field("Line No.")));
        }
        field(11; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
            DataClassification = ToBeClassified;
        }
        field(12; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(13; "Amount Including VAT"; Decimal)
        {
            Caption = 'Amount Including VAT';
            DataClassification = ToBeClassified;
        }
        field(14; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            DataClassification = ToBeClassified;
        }
        field(15; "Line Amount Inc. Discount"; Decimal)
        {
            Caption = 'Line Amount Inc. Discount';
            DataClassification = ToBeClassified;
        }
        field(16; "Global Dimension 1 Code"; Code[30])
        {
            Caption = 'Global Dimension 1 Code';
            DataClassification = ToBeClassified;
        }
        field(17; "Region Name"; Text[250])
        {
            Caption = 'Region Name';
            DataClassification = ToBeClassified;
        }
        field(18; "Global Dimension 2 Code"; Code[30])
        {
            Caption = 'Global Dimension 2 Code';
            DataClassification = ToBeClassified;
        }
        field(19; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }
        field(20; "External Document No."; Code[250])
        {
            Caption = 'External Document No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Invoice Header"."External Document No." where("No." = field("Document No.")));
        }
        field(21; "Itemgroup Code"; Text[250])
        {
            Caption = 'Itemgroup Code';
            DataClassification = ToBeClassified;
        }
        field(22; "Gen. Bus. Posting Group"; Code[10])
        {
            Caption = 'Gen. Bus. Posting Group';
            DataClassification = ToBeClassified;
        }
        field(23; "Gen. Prod. Posting Group"; Code[10])
        {
            Caption = 'Gen. Prod. Posting Group';
            DataClassification = ToBeClassified;
        }
        field(24; "SO Date"; Date)
        {
            Caption = 'SO Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Order Date" where("No." = field("Order No.")));
        }
        field(25; "Parent Customer Name"; Text[250])
        {
            Caption = 'Parent Customer Name';
            FieldClass = FlowField;
            TableRelation = Customer."Parent Cust Name";
            CalcFormula = lookup(Customer."Parent Cust Name" where("No." = field("Sell-to Customer No.")));
        }
        field(26; "Sell-to Customer Name"; Text[250])
        {
            Caption = 'Sell-to Customer Name';
            FieldClass = FlowField;
            TableRelation = Customer.Name;
            CalcFormula = lookup(Customer."Parent Cust Name" where("No." = field("Sell-to Customer No.")));
        }
        field(27; "Transaction Type"; Code[10])
        {
            Caption = 'Transaction Type';
            DataClassification = ToBeClassified;
        }
        field(28; "Transaction Specification"; Code[10])
        {
            Caption = 'Transaction Specification';
            DataClassification = ToBeClassified;
        }
        field(29; "Order No."; Code[30])
        {
            Caption = 'Order No.';
            DataClassification = ToBeClassified;
        }
        field(30; "Shipment No."; Code[30])
        {
            Caption = 'Shipment No.';
            DataClassification = ToBeClassified;
        }
        field(31; "Shipment Posting Date"; Date)
        {
            Caption = 'Shipment Posting Date';
            DataClassification = ToBeClassified;
        }
        field(32; "Sell-to Customer No."; Code[30])
        {
            Caption = 'Sell-to Customer No.';
            DataClassification = ToBeClassified;
        }
        field(33; "Sell-to Customer Address"; Text[250])
        {
            Caption = 'Sell-to Customer Address';
            FieldClass = FlowField;
            TableRelation = Customer.Address;
            CalcFormula = lookup(Customer.Address where("No." = field("Sell-to Customer No.")));
        }
        field(34; "Bill-to Customer No."; Code[30])
        {
            Caption = 'MyField';
            DataClassification = ToBeClassified;
        }
        field(35; "Bill-to Customer Name"; Text[250])
        {
            Caption = 'Bill-to Customer Name';
            FieldClass = FlowField;
            TableRelation = Customer.Name;
            CalcFormula = lookup(Customer.Name where("No." = field("Bill-to Customer No.")));
        }
        field(36; "Bill-to Customer Address"; Text[250])
        {
            Caption = 'Bill-to Customer Address';
            FieldClass = FlowField;
            TableRelation = Customer.Address;
            CalcFormula = lookup(Customer.Address where("No." = field("Bill-to Customer No.")));
        }

        field(37; "Parent Customer Code"; Code[20])
        {
            Caption = 'Parent Customer Code';
            FieldClass = FlowField;
            TableRelation = Customer."Parent Cust";
            CalcFormula = lookup(Customer."Parent Cust" where("No." = field("Sell-to Customer No.")));
        }
        field(38; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Invoice Header"."Currency Code" where("No." = field("Document No.")));
        }
        field(39; "Type"; Enum "Sales Line Type")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(40; "VAT Prod. Posting Group"; Code[10])
        {
            Caption = 'VAT Prod. Posting Group';
            DataClassification = ToBeClassified;
        }
        field(41; "Area"; Text[100])
        {
            Caption = 'Area';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Area Name" where("No." = field("Order No.")));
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