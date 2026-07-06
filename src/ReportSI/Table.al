table 50209 "Sales Invoice Report IT"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PK"; Integer)
        {
            Caption = 'PK';
            DataClassification = ToBeClassified;
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Posting Date" where("Entry No." = field(PK)));
        }
        field(3; "Document Type"; Enum "Gen. Journal Document Type")
        {
            Caption = 'Document Type';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Document Type" where("Entry No." = field(PK)));
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Document No." where("Entry No." = field(PK)));
        }
        field(5; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Customer No." where("Entry No." = field(PK)));
        }
        field(6; "Description"; Text[100])
        {
            Caption = 'Description';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Description" where("Entry No." = field(PK)));
        }
        field(7; "Amount"; Decimal)
        {
            Caption = 'Amount';
            AutoFormatType = 1;
            CalcFormula = sum("Detailed Cust. Ledg. Entry".Amount where("Ledger Entry Amount" = const(true),
                                                                         "Cust. Ledger Entry No." = field(PK)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Original Amt. (LCY)"; Decimal)
        {
            Caption = 'Original Amt. (LCY)';
            AutoFormatType = 1;
            CalcFormula = sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" where("Cust. Ledger Entry No." = field(PK),
                                                                                 "Entry Type" = filter("Initial Entry")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Remaining Amount"; Decimal)
        {
            Caption = 'Remaining Amount';
            CalcFormula = sum("Detailed Cust. Ledg. Entry"."Amount" where("Cust. Ledger Entry No." = field(PK)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Remaining Amt. (LCY)"; Decimal)
        {
            Caption = 'Remaining Amt. (LCY)';
            CalcFormula = sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" where("Cust. Ledger Entry No." = field(PK)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Due Date"; Date)
        {
            Caption = 'Due Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Due Date" where("Entry No." = field(PK)));
        }
        field(12; "CustomerGroup Code"; Code[20])
        {
            Caption = 'CustomerGroup Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Global Dimension 2 Code" where("Entry No." = field(PK)));
        }
        field(13; "Region Code"; Code[20])
        {
            Caption = 'Region Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Global Dimension 1 Code" where("Entry No." = field(PK)));
        }
        field(14; "User ID"; Code[50])
        {
            Caption = 'User ID';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."User ID" where("Entry No." = field(PK)));
        }
        field(15; "Name"; Text[100])
        {
            Caption = 'Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
        }
        field(16; "Parent Customer Name"; Text[250])
        {
            Caption = 'Parent Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer."Parent Cust Name" where("No." = field("Customer No.")));
        }
        field(17; "Last Payment Date"; Date)
        {
            Caption = 'Last Payment Date';
            DataClassification = ToBeClassified;
        }
        field(18; "Last Payment Number"; Code[30])
        {
            Caption = 'Last Payment Number';
            DataClassification = ToBeClassified;
        }
        field(19; "Aging Days from (LPD)"; Integer)
        {
            Caption = 'Aging from (LPD)';
            DataClassification = ToBeClassified;
        }
        field(20; "Applied Document"; Text[2048])
        {
            Caption = 'Applied Document';
            DataClassification = ToBeClassified;
        }
        field(21; "Payment Method Code"; Code[10])
        {
            Caption = 'Payment Method Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Payment Method Code" where("Entry No." = field(PK)));
        }
        field(22; "Sales (LCY)"; Decimal)
        {
            Caption = 'Sales (LCY)';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Sales (LCY)" where("Entry No." = field(PK)));
        }
        field(23; "Dimension Set Id"; Integer)
        {
            Caption = 'Dimension Set Id';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Dimension Set Id" where("Entry No." = field(PK)));
        }
        field(24; "Area Code"; Code[20])
        {
            Caption = 'Area Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Set Entry"."Dimension Value Code" where("Dimension Set ID" = field("Dimension Set ID"),
                                                                                    "Global Dimension No." = const(8)));
        }
        field(25; "ProductClassification Code"; Code[20])
        {
            Caption = 'ProductClassification Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Set Entry"."Dimension Value Code" where("Dimension Set ID" = field("Dimension Set ID"),
                                                                                    "Global Dimension No." = const(5)));
        }
        field(26; "Expense Code"; Code[20])
        {
            Caption = 'Expense Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Set Entry"."Dimension Value Code" where("Dimension Set ID" = field("Dimension Set ID"),
                                                                                    "Global Dimension No." = const(5)));
        }
        field(27; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Source Code" where("Entry No." = field(PK)));
        }
        field(28; "Pmt. Discount Date"; Date)
        {
            Caption = 'Pmt. Discount Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Pmt. Discount Date" where("Entry No." = field(PK)));
        }
        field(29; "Pmt. Disc. Tolerance Date"; Date)
        {
            Caption = 'Pmt. Disc. Tolerance Date';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Pmt. Disc. Tolerance Date" where("Entry No." = field(PK)));
        }
        field(30; "Original Pmt. Disc. Possible"; Decimal)
        {
            Caption = 'Original Pmt. Disc. Possible';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Original Pmt. Disc. Possible" where("Entry No." = field(PK)));
        }
        field(31; "Remaining Pmt. Disc. Possible"; Decimal)
        {
            Caption = 'Remaining Pmt. Disc. Possible';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Remaining Pmt. Disc. Possible" where("Entry No." = field(PK)));
        }
        field(32; "Max. Payment Tolerance"; Decimal)
        {
            Caption = 'Max. Payment Tolerance';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Max. Payment Tolerance" where("Entry No." = field(PK)));
        }
        field(33; "Parent Customer Code IT"; Code[30])
        {
            Caption = 'Parent Customer Code';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer."Parent Cust" where("No." = field("Customer No.")));
        }
        field(34; "Parent Customer Name IT"; Text[300])
        {
            Caption = 'Parent Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer."Parent Cust Name" where("No." = field("Customer No.")));
        }
        field(35; "Open"; Boolean)
        {
            Caption = 'Open';
            FieldClass = FlowField;
            CalcFormula = lookup("Cust. Ledger Entry"."Open" where("Entry No." = field(PK)));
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