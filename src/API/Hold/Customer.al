page 50265 "API Customer"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'Customer';

    EntityCaption = 'Customer';
    EntitySetCaption = 'Customer';
    EntityName = 'Customer';

    ODataKeyFields = "No.";
    SourceTable = "Customer";

    Extensible = false;
    DelayedInsert = true;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("CustomerNo"; Rec."No.")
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
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field(Branch; Rec."Global Dimension 1 Code")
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
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
                field("ParentCustomerCode"; Rec."Parent Customer Code")
                {
                    ApplicationArea = All;
                }
                field("ParentCustomerName"; Rec."Parent Customer Name")
                {
                    ApplicationArea = All;
                }
                field("ShiptoCode"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                }
                field("GlobalDimension2Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("CustomerPostingGroup"; Rec."Customer Posting Group")
                {
                    ApplicationArea = All;
                }
                field("CurrencyCode"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field("CustomerPriceGroup"; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                }
                field("PaymentTermsCode"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                }
                field("InvoiceDiscCode"; Rec."Invoice Disc. Code")
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("BilltoCustomerNo"; Rec."Bill-to Customer No.")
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
                field("MobilePhoneNo"; Rec."Mobile Phone No.")
                {
                    ApplicationArea = All;
                }
                field(PKP; Rec.PKP)
                {
                    ApplicationArea = All;
                }
                field("ParentCustName"; Rec."Parent Cust Name")
                {
                    ApplicationArea = All;
                }
                field("IncotermMethodCode"; Rec."Incoterm Method Code")
                {
                    ApplicationArea = All;
                }
                field("TaxName"; Rec."Pajak Name")
                {
                    ApplicationArea = All;
                }
                field("TaxAddress"; Rec."Pajak Address")
                {
                    ApplicationArea = All;
                }

                field("IDCard"; Rec."No. KTP")
                {
                    ApplicationArea = All;
                }

                field(Street; Rec.Jalan)
                {
                    ApplicationArea = All;
                }
                field(Blok; Rec.Blok)
                {
                    ApplicationArea = All;
                }
                field("NoBlok"; Rec."No. Blok")
                {
                    ApplicationArea = All;
                }
                field(RT; Rec.RT)
                {
                    ApplicationArea = All;
                }
                field(RW; Rec.RW)
                {
                    ApplicationArea = All;
                }
                field(Kecamatan; Rec.Kecamatan)
                {
                    ApplicationArea = All;
                }
                field(Kelurahan; Rec.Kelurahan)
                {
                    ApplicationArea = All;
                }
                field(Kabupaten; Rec.Kabupaten)
                {
                    ApplicationArea = All;
                }
                field(Provinsi; Rec.Provinsi)
                {
                    ApplicationArea = All;
                }
                field("IDTKU"; Rec."GTS ID TKU")
                {
                    ApplicationArea = All;
                }
                field("DocumentType"; Rec."GTS Document Type")
                {
                    ApplicationArea = All;
                }
                field("TaxAddressCode"; Rec."Pajak Address Code")
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}