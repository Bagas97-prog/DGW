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
        field(50208; "Tempo Date"; Date)
        {
            Caption = 'Tempo Date';
            DataClassification = ToBeClassified;
        }
        field(50209; "Tempo Type"; Code[30])
        {
            Caption = 'Tempo Type';
            DataClassification = ToBeClassified;
            TableRelation = "Tempo Type"."Tempo Type";
            ValidateTableRelation = false;
        }
        modify("Due Date")
        {
            trigger OnAfterValidate()
            var
                PayTerm: Record "Payment Terms";
            begin
                if Rec."Payment Terms Code" = '' then
                    exit;

                if PayTerm.Get(Rec."Payment Terms Code") then
                    Rec."Tempo Date" := CalcDate('<+30D>', Rec."Due Date");
                // Rec."Tempo Date" := CalcDate(PayTerm."Due Date Calculation", Rec."Due Date");
            end;
        }
        modify("Payment Terms Code")
        {
            trigger OnAfterValidate()
            var
                PayTerm: Record "Payment Terms";
            begin
                if Rec."Payment Terms Code" = '' then
                    exit;

                if PayTerm.Get(Rec."Payment Terms Code") then
                    Rec."Tempo Date" := CalcDate('<+30D>', Rec."Due Date");
                // Rec."Tempo Date" := CalcDate(PayTerm."Due Date Calculation", Rec."Due Date");
            end;
        }
    }
}