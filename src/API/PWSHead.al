page 50273 "API IT Pstd Whse Shpt Hdr"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_PostedWhseShipmentHeaders';
    EntityCaption = 'IT_PostedWhseShipmentHeader';
    EntitySetCaption = 'IT_PostedWhseShipmentHeaders';
    EntityName = 'IT_PostedWhseShipmentHeader';

    ODataKeyFields = SystemId;
    SourceTable = "Posted Whse. Shipment Header";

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
                field(no; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(assignedUserId; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                }
                field(assignmentDate; Rec."Assignment Date")
                {
                    ApplicationArea = All;
                }
                field(assignmentTime; Rec."Assignment Time")
                {
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                }
                field(shipmentMethodCode; Rec."Shipment Method Code")
                {
                    ApplicationArea = All;
                }
                field(whseShipmentNo; Rec."Whse. Shipment No.")
                {
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field(vehicleNo; Rec."vehicle no.")
                {
                    ApplicationArea = All;
                }
                field(containerName; Rec."Container Name")
                {
                    ApplicationArea = All;
                }
                field(remark; Rec.Remark)
                {
                    ApplicationArea = All;
                }
                field(vehicleNo2; Rec."Vehicle no") // Peringatan: Duplikasi spesifikasi dari input
                {
                    ApplicationArea = All;
                }
                field(containerNo; Rec."Container no")
                {
                    ApplicationArea = All;
                }
                field(jenisKendaraan; Rec."jenis Kendaraan")
                {
                    ApplicationArea = All;
                }
                field(expedisi; Rec.Expedisi)
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(contact; Rec.Contact)
                {
                    ApplicationArea = All;
                }
                field(phoneNo; Rec."Phone No")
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