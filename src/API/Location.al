page 50275 "API IT Location"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_Locations';
    EntityCaption = 'IT_Location';
    EntitySetCaption = 'IT_Locations';
    EntityName = 'IT_Location';

    ODataKeyFields = SystemId;
    SourceTable = Location;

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
                field(code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(defaultBinCode; Rec."Default Bin Code")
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
                field(phoneNo; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field(phoneNo2; Rec."Phone No. 2")
                {
                    ApplicationArea = All;
                }
                field(telexNo; Rec."Telex No.")
                {
                    ApplicationArea = All;
                }
                field(faxNo; Rec."Fax No.")
                {
                    ApplicationArea = All;
                }
                field(contact; Rec.Contact)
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
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(useAsInTransit; Rec."Use As In-Transit")
                {
                    ApplicationArea = All;
                }
                field(requirePutAway; Rec."Require Put-away")
                {
                    ApplicationArea = All;
                }
                field(requirePick; Rec."Require Pick")
                {
                    ApplicationArea = All;
                }
                field(crossDockDueDateCalc; Rec."Cross-Dock Due Date Calc.")
                {
                    ApplicationArea = All;
                }
                field(useCrossDocking; Rec."Use Cross-Docking")
                {
                    ApplicationArea = All;
                }
                field(requireReceive; Rec."Require Receive")
                {
                    ApplicationArea = All;
                }
                field(requireShipment; Rec."Require Shipment")
                {
                    ApplicationArea = All;
                }
                field(binMandatory; Rec."Bin Mandatory")
                {
                    ApplicationArea = All;
                }
                field(directedPutAwayAndPick; Rec."Directed Put-away and Pick")
                {
                    ApplicationArea = All;
                }
                field(defaultBinSelection; Rec."Default Bin Selection")
                {
                    ApplicationArea = All;
                }
                field(outboundWhseHandlingTime; Rec."Outbound Whse. Handling Time")
                {
                    ApplicationArea = All;
                }
                field(inboundWhseHandlingTime; Rec."Inbound Whse. Handling Time")
                {
                    ApplicationArea = All;
                }
                field(putAwayTemplateCode; Rec."Put-away Template Code")
                {
                    ApplicationArea = All;
                }
                field(usePutAwayWorksheet; Rec."Use Put-away Worksheet")
                {
                    ApplicationArea = All;
                }
                field(pickAccordingToFefo; Rec."Pick According to FEFO")
                {
                    ApplicationArea = All;
                }
                field(allowBreakbulk; Rec."Allow Breakbulk")
                {
                    ApplicationArea = All;
                }
                field(binCapacityPolicy; Rec."Bin Capacity Policy")
                {
                    ApplicationArea = All;
                }
                field(pickBinPolicy; Rec."Pick Bin Policy")
                {
                    ApplicationArea = All;
                }
                field(checkWhseClass; Rec."Check Whse. Class")
                {
                    ApplicationArea = All;
                }
                field(putAwayBinPolicy; Rec."Put-away Bin Policy")
                {
                    ApplicationArea = All;
                }
                field(openShopFloorBinCode; Rec."Open Shop Floor Bin Code")
                {
                    ApplicationArea = All;
                }
                field(toProductionBinCode; Rec."To-Production Bin Code")
                {
                    ApplicationArea = All;
                }
                field(fromProductionBinCode; Rec."From-Production Bin Code")
                {
                    ApplicationArea = All;
                }
                field(prodConsumpWhseHandling; Rec."Prod. Consump. Whse. Handling")
                {
                    ApplicationArea = All;
                }
                field(adjustmentBinCode; Rec."Adjustment Bin Code")
                {
                    ApplicationArea = All;
                }
                field(prodOutputWhseHandling; Rec."Prod. Output Whse. Handling")
                {
                    ApplicationArea = All;
                }
                field(alwaysCreatePutAwayLine; Rec."Always Create Put-away Line")
                {
                    ApplicationArea = All;
                }
                field(alwaysCreatePickLine; Rec."Always Create Pick Line")
                {
                    ApplicationArea = All;
                }
                field(specialEquipment; Rec."Special Equipment")
                {
                    ApplicationArea = All;
                }
                field(receiptBinCode; Rec."Receipt Bin Code")
                {
                    ApplicationArea = All;
                }
                field(shipmentBinCode; Rec."Shipment Bin Code")
                {
                    ApplicationArea = All;
                }
                field(crossDockBinCode; Rec."Cross-Dock Bin Code")
                {
                    ApplicationArea = All;
                }
                field(toAssemblyBinCode; Rec."To-Assembly Bin Code")
                {
                    ApplicationArea = All;
                }
                field(fromAssemblyBinCode; Rec."From-Assembly Bin Code")
                {
                    ApplicationArea = All;
                }
                field(asmToOrderShptBinCode; Rec."Asm.-to-Order Shpt. Bin Code")
                {
                    ApplicationArea = All;
                }
                field(toJobBinCode; Rec."To-Job Bin Code")
                {
                    ApplicationArea = All;
                }
                field(asmConsumpWhseHandling; Rec."Asm. Consump. Whse. Handling")
                {
                    ApplicationArea = All;
                }
                field(jobConsumpWhseHandling; Rec."Job Consump. Whse. Handling")
                {
                    ApplicationArea = All;
                }
                field(baseCalendarCode; Rec."Base Calendar Code")
                {
                    ApplicationArea = All;
                }
                field(useAdcs; Rec."Use ADCS")
                {
                    ApplicationArea = All;
                }
                field(external; Rec.External)
                {
                    ApplicationArea = All;
                }
                field(isQrt; Rec."is QRT")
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