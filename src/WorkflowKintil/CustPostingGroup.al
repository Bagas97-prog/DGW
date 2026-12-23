page 50284 "API IT CustPostGroup"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_CustPostGroup';

    EntityCaption = 'CustPostGroup';
    EntitySetCaption = 'CustPostGroup';
    EntityName = 'IT_CustPostGroup';

    ODataKeyFields = SystemId;
    SourceTable = "Customer Posting Group";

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