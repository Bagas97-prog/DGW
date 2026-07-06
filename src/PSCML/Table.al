table 50204 "PSCML"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }
        field(3; "Sell-to Customer Name"; Text[250])
        {
            Caption = 'Sell-to Customer Name';
            FieldClass = FlowField;
            TableRelation = Customer."Name";
            CalcFormula = lookup(Customer."Name" where("No." = field("Sell-to Customer No.")));
        }
        field(4; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(5; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(6; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = ToBeClassified;
        }
        field(7; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            DataClassification = ToBeClassified;
        }
        field(8; "Cost Amount Actual (LCY)"; Decimal)
        {
            Caption = 'Cost Amount Actual (LCY)';
            DataClassification = ToBeClassified;
        }
        field(9; "Global Dimension 1 Code"; Code[30])
        {
            Caption = 'Global Dimension 1 Code';
            DataClassification = ToBeClassified;
        }
        field(10; "Global Dimension 2 Code"; Code[30])
        {
            Caption = 'Global Dimension 2 Code';
            DataClassification = ToBeClassified;
        }
        field(11; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }
        field(12; "Document No."; Code[30])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(13; "External Document No."; Code[70])
        {
            Caption = 'External Document No.';
            FieldClass = FlowField;
            TableRelation = "Sales Cr.Memo Header"."External Document No.";
            CalcFormula = lookup("Sales Cr.Memo Header"."External Document No." where("No." = field("Document No.")));
        }
        field(14; "Gen. Bus. Posting Group"; code[30])
        {
            Caption = 'Gen. Bus. Posting Group';
            DataClassification = ToBeClassified;
        }
        field(15; "Gen. Prod. Posting Group"; code[30])
        {
            Caption = 'Gen. Prod. Posting Group';
            DataClassification = ToBeClassified;
        }
        field(16; "Parent Customer Name"; Text[250])
        {
            Caption = 'Parent Customer Name';
            FieldClass = FlowField;
            TableRelation = Customer."Parent Cust Name";
            CalcFormula = lookup(Customer."Parent Cust Name" where("No." = field("Sell-to Customer No.")));
        }
        field(17; "Transaction Type"; Code[10])
        {
            Caption = 'Transaction Type';
            DataClassification = ToBeClassified;
        }
        field(18; "Transaction Specification"; Code[10])
        {
            Caption = 'Transaction Specification';
            DataClassification = ToBeClassified;
        }
        field(19; "Return Order No."; Code[30])
        {
            Caption = 'Return Order No.';
            DataClassification = ToBeClassified;
        }
        field(20; "Return Receipt No."; Code[30])
        {
            Caption = 'Return Receipt No.';
            DataClassification = ToBeClassified;
        }
        field(21; "Sell-to Customer No."; Code[30])
        {
            Caption = 'Sell-to Customer No.';
            DataClassification = ToBeClassified;
        }
        field(22; "Bill-to Customer No."; Code[30])
        {
            Caption = 'Bill-to Customer No.';
            DataClassification = ToBeClassified;
        }
        field(23; "Bill-to Customer Name"; Text[250])
        {
            Caption = 'Bill-to Customer Name';
            FieldClass = FlowField;
            TableRelation = Customer.Name;
            CalcFormula = lookup(Customer.Name where("No." = field("Bill-to Customer No.")));
        }
        field(24; "Parent Customer Code"; Code[30])
        {
            Caption = 'Parent Customer Code';
            FieldClass = FlowField;
            TableRelation = Customer."Parent Cust";
            CalcFormula = lookup(Customer."Parent Cust" where("No." = field("Sell-to Customer No.")));
        }
        field(25; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            FieldClass = FlowField;
            TableRelation = "Sales Cr.Memo Header"."Currency Code";
            CalcFormula = lookup("Sales Cr.Memo Header"."Currency Code" where("No." = field("Document No.")));
        }

        field(26; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(27; "Type"; Enum "Sales Line Type")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(28; "Item No."; Code[30])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(29; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
        }
        field(30; "VAT Prod. Posting Group"; Code[10])
        {
            Caption = 'VAT Prod. Posting Group';
            DataClassification = ToBeClassified;
        }
        field(31; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
            DataClassification = ToBeClassified;
        }
        field(32; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(33; "Amount Including VAT"; Decimal)
        {
            Caption = 'Amount Including VAT';
            DataClassification = ToBeClassified;
        }
        field(34; "Cost Amount (Actual)"; Decimal)
        {
            Caption = 'Cost Amount (Actual)';
            DataClassification = ToBeClassified;
        }
        field(35; "Region Name"; Text[250])
        {
            Caption = 'Region Name';
            DataClassification = ToBeClassified;
        }
        field(36; "Area"; Text[100])
        {
            Caption = 'Area';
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