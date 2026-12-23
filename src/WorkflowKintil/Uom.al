page 50294 "API IT Uom"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_Uom';

    EntityCaption = 'Uom';
    EntitySetCaption = 'Uom';
    EntityName = 'IT_Uom';

    ODataKeyFields = SystemId;
    SourceTable = "Unit of Measure";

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
                field(node; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}