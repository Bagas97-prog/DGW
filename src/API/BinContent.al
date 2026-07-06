page 50271 "API IT Bin Content"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_BinContents';
    EntityCaption = 'IT_BinContent';
    EntitySetCaption = 'IT_BinContents';
    EntityName = 'IT_BinContent';

    ODataKeyFields = SystemId;
    SourceTable = "Bin Content";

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
                field(locationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    ApplicationArea = All;
                }
                field(warehouseClassCode; Rec."Warehouse Class Code")
                {
                    ApplicationArea = All;
                }
                field(blockMovement; Rec."Block Movement")
                {
                    ApplicationArea = All;
                }
                field(minQty; Rec."Min. Qty.")
                {
                    ApplicationArea = All;
                }
                field(maxQty; Rec."Max. Qty.")
                {
                    ApplicationArea = All;
                }
                field(binRanking; Rec."Bin Ranking")
                {
                    ApplicationArea = All;
                }
                field(fixed; Rec.Fixed)
                {
                    ApplicationArea = All;
                }
                field(crossDockBin; Rec."Cross-Dock Bin")
                {
                    ApplicationArea = All;
                }
                field(default; Rec.Default)
                {
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(dedicated; Rec.Dedicated)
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