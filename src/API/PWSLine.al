page 50274 "API IT Pstd Whse Shpt Line"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_PostedWhseShipmentLines';
    EntityCaption = 'IT_PostedWhseShipmentLine';
    EntitySetCaption = 'IT_PostedWhseShipmentLines';
    EntityName = 'IT_PostedWhseShipmentLine';

    ODataKeyFields = SystemId;
    SourceTable = "Posted Whse. Shipment Line";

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
                field(lineNo; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                }
                field(sourceNo; Rec."Source No.")
                {
                    ApplicationArea = All;
                }
                field(sourceLineNo; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                }
                field(sourceDocument; Rec."Source Document")
                {
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(shelfNo; Rec."Shelf No.")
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
                field(itemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field(qtyBase; Rec."Qty. (Base)")
                {
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    ApplicationArea = All;
                }
                field(destinationType; Rec."Destination Type")
                {
                    ApplicationArea = All;
                }
                field(destinationNo; Rec."Destination No.")
                {
                    ApplicationArea = All;
                }
                field(shippingAdvice; Rec."Shipping Advice")
                {
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    ApplicationArea = All;
                }
                field(postedSourceDocument; Rec."Posted Source Document")
                {
                    ApplicationArea = All;
                }
                field(postedSourceNo; Rec."Posted Source No.")
                {
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field(whseShipmentNo; Rec."Whse. Shipment No.")
                {
                    ApplicationArea = All;
                }
                field(whseShipmentLineNo; Rec."Whse Shipment Line No.")
                {
                    ApplicationArea = All;
                }
                field(qtyNPB1; Rec."Qty NPB1")
                {
                    ApplicationArea = All;
                }
                field(uomNPB1; Rec."UOM NPB1")
                {
                    ApplicationArea = All;
                }
                field(qtyNPB2; Rec."Qty NPB2")
                {
                    ApplicationArea = All;
                }
                field(uomNPB2; Rec."UOM NPB2")
                {
                    ApplicationArea = All;
                }
                field(qtyNPB1Base; Rec."Qty NPB1 (Base)")
                {
                    ApplicationArea = All;
                }
                field(qtyNPB2Base; Rec."Qty NPB2 (Base)")
                {
                    ApplicationArea = All;
                }
                field(qtyBoxJarDrum; Rec."QTY BOX/JAR/DRUM")
                {
                    ApplicationArea = All;
                }
                field(qtyPcs; Rec."QTY PCS")
                {
                    ApplicationArea = All;
                }
                field(uomBoxJarDrum; Rec."UOM BOX/JAR/DRUM")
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