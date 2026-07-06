tableextension 50200 "Customers Extension" extends Customer
{
    fields
    {
        field(50200; "Parent Cust"; Code[20])
        {
            Caption = 'Parent Cust';
            DataClassification = ToBeClassified;
            TableRelation = Customer."No.";
            trigger OnValidate()
            var
                Bcust: Record customer;
            begin
                Bcust.Reset();
                Bcust.SetRange("No.", rec."Parent Cust");
                if Bcust.FindFirst() then rec."Parent Cust Name" := Bcust.Name;
                if rec."Parent Cust" = '' then rec."Parent Cust Name" := '';
            end;
        }

        field(50201; "Parent Cust Name"; Text[250])
        {
            Caption = 'Parent Cust Name';
            DataClassification = ToBeClassified;
            TableRelation = Customer.Name;
        }


    }
}