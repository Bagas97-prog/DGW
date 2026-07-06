page 50276 "API IT ShipToAddress"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_ShipToAddresses';
    EntityCaption = 'IT_ShipToAddress';
    EntitySetCaption = 'IT_ShipToAddresses';
    EntityName = 'IT_ShipToAddress';

    ODataKeyFields = SystemId;
    SourceTable = "Ship-to Address";

    Extensible = false;
    DelayedInsert = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Editable = false;
    DataAccessIntent = ReadOnly;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(customerNo; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field(code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(name2; Rec."Name 2")
                {
                    ApplicationArea = All;
                }
                field(address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field(address2; Rec."Address 2")
                {
                    ApplicationArea = All;
                }
                field(city; Rec.City)
                {
                    ApplicationArea = All;
                }
                field(contact; Rec.Contact)
                {
                    ApplicationArea = All;
                }
                field(phoneNo; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field(telexNo; Rec."Telex No.")
                {
                    ApplicationArea = All;
                }
                field(salespersonCode; Rec."Salesperson Code")
                {
                    ApplicationArea = All;
                }
                field(shipmentMethodCode; Rec."Shipment Method Code")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                }
                field(placeOfExport; Rec."Place of Export")
                {
                    ApplicationArea = All;
                }
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(lastDateModified; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(faxNo; Rec."Fax No.")
                {
                    ApplicationArea = All;
                }
                field(telexAnswerBack; Rec."Telex Answer Back")
                {
                    ApplicationArea = All;
                }
                field(gln; Rec.GLN)
                {
                    ApplicationArea = All;
                }
                field(postCode; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field(county; Rec.County)
                {
                    ApplicationArea = All;
                }
                field(email; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field(homePage; Rec."Home Page")
                {
                    ApplicationArea = All;
                }
                field(taxAreaCode; Rec."Tax Area Code")
                {
                    ApplicationArea = All;
                }
                field(taxLiable; Rec."Tax Liable")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                }
                field(serviceZoneCode; Rec."Service Zone Code")
                {
                    ApplicationArea = All;
                }
                field(systemId; Rec.SystemId)
                {
                    ApplicationArea = All;
                }
                field(systemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
                field(systemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field(systemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}