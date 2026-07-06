page 50264 "API Vendor"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'Vendor';

    EntityCaption = 'Vendor';
    EntitySetCaption = 'Vendor';
    EntityName = 'Vendor';

    ODataKeyFields = "No.";
    SourceTable = "Vendor";

    Extensible = false;
    DelayedInsert = true;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("SearchName"; Rec."Search Name")
                {
                    ApplicationArea = All;
                }
                field("Name2"; Rec."Name 2")
                {
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Address2"; Rec."Address 2")
                {
                    ApplicationArea = All;
                }
                field(Contact; Rec.Contact)
                {
                    ApplicationArea = All;
                }
                field("PhoneNo"; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("VendorPostingGroup"; Rec."Vendor Posting Group")
                {
                    ApplicationArea = All;
                }
                field("CurrencyCode"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field("RegistrationNumber"; Rec."Registration Number")
                {
                    ApplicationArea = All;
                }
                field("PaymentTermsCode"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                }
                field("CountryRegionCode"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
                field("PricesIncludingVAT"; Rec."Prices Including VAT")
                {
                    ApplicationArea = All;
                }
                field("FaxNo"; Rec."Fax No.")
                {
                    ApplicationArea = All;
                }
                field("VATRegistrationNo"; Rec."VAT Registration No.")
                {
                    ApplicationArea = All;
                }
                field("GenBusPostingGroup"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("PostCode"; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field("Email"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field("VATBusPostingGroup"; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("PreferredBankAccountCode"; Rec."Preferred Bank Account Code")
                {
                    ApplicationArea = All;
                }
                field("MobilePhoneNo"; Rec."Mobile Phone No.")
                {
                    ApplicationArea = All;
                }
                field("Expedisi"; Rec."Expedisi.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}