tableextension 50201 "Sales Header Ext" extends "Sales Header"
{
    fields
    {
        field(50200; "Notes"; Text[300])
        {
            Caption = 'Notes';
            DataClassification = ToBeClassified;
        }
        field(50201; "Area Name"; Text[100])
        {
            Caption = 'Area Name';
            DataClassification = ToBeClassified;
        }
        field(50202; "Bank Account"; Code[30])
        {
            Caption = 'Bank Account';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
            trigger OnValidate()
            var
                Bank: Record "Bank Account";
            begin
                if Bank.get(Rec."Bank Account") then begin
                    "Bank Account No" := "Bank Account No";
                    "Bank Branch No." := Bank."Bank Branch No.";
                end
                else begin
                    "Bank Account No" := '';
                    "Bank Branch No." := '';
                end;
            end;
        }
        field(50203; "Bank Account No"; Text[50])
        {
            Caption = 'Bank Account No';
            DataClassification = ToBeClassified;
        }
        field(50204; "Bank Branch No."; Text[50])
        {
            Caption = 'Bank Branch No.';
            DataClassification = ToBeClassified;
        }
        field(50205; "Parent Cust"; Code[20])
        {
            Caption = 'Parent Cust';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer."Parent Customer Code" where("No." = field("Sell-to Customer No.")));
        }
        field(50206; "Parent Cust Name"; Text[250])
        {
            Caption = 'Parent Cust Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer."Parent Customer Name" where("No." = field("Sell-to Customer No.")));
        }
        field(50207; "Selected BSO"; Code[50])
        {
            Caption = 'Selected BSO';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = const("Sales Document Type"::"Blanket Order"));
        }

    }

}