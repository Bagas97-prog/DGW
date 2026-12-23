report 50200 "Production Order Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/ProductionOrderReport.rdl';
    Caption = 'Production Order Report';
    // WordMergeDataItem = "Warehouse Shipment Header";
    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            column(No_; "No.") { }
            column(Document_Date; "Document Date") { }
            column(Bill_to_Name; "Bill-to Name") { }
            column(Bill_to_Address; "Bill-to Address") { }
            column(Bill_to_Address_2; "Bill-to Address 2") { }
            column(Bill_to_City; "Bill-to City") { }
            column(Bank_Account; BankAccountName) { }
            column(Bank_Account_No; BankAccountNo) { }
            column(Bank_Branch_No_; BankBranch) { }
            column(External_Document_No_; "External Document No.") { }
            column(Payment_Terms_Code; "Payment Terms Code") { }
            column(IncotermDesc; IncotermDesc) { }
            dataitem("Company Information"; "Company Information")
            {
                column(Name; Name) { }
                column(Address; Address) { }
                column(City; City) { }
            }
            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLinkReference = "Sales Header";
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = where(type = filter(<> ''));

                column(Description; Description) { }
                column(Quantity; Quantity) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(Unit_Price; "Unit Price") { }
                column(Amount; Amount) { }
                column(Line_Discount_Amount; "Line Discount Amount") { }
                column(Line_Amount; "Line Amount") { }
                column(Amount_Including_VAT; "Amount Including VAT") { }
                column(Type; Type) { }
                column(VAT__; "VAT %") { }
            }
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(BankInfo)
                {
                    Caption = 'Bank List';
                    field(BankAccount; BankNo)
                    {
                        Caption = 'Select Bank Account';
                        TableRelation = "Bank Account"."No.";
                        ApplicationArea = All;
                    }
                    field(Incoterm; IncotermCode)
                    {
                        Caption = 'Select Incoterm';
                        TableRelation = "Incoterm IT".Code;
                        ApplicationArea = All;
                    }
                }
            }
        }
    }
    var
        BankNo: Code[20];
        BankAccountNo: Text[30];
        BankAccountName: Text[100];
        BankBranch: Text[20];
        Bank: Record "Bank Account";
        Incoterm: Record "Incoterm IT";
        IncotermCode: Code[30];
        IncotermDesc: Text[100];

    trigger OnPreReport()
    begin
        if BankNo = '' then Error('Bank cant be empty!');
        if IncotermCode = '' then Error('Incoterm cant be empty!');
        if Bank.Get(BankNo) then begin
            BankAccountNo := Bank."Bank Account No.";
            BankAccountName := Bank.Name;
            BankBranch := Bank."Bank Branch No.";
        end
        else begin
            BankAccountNo := '';
            BankAccountName := '';
            BankBranch := '';
        end;
        if Incoterm.Get(IncotermCode) then
            IncotermDesc := Incoterm.Description
        else
            IncotermDesc := '';
    end;
}

