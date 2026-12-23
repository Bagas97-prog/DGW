page 50280 "API IT Incoterm"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_Incoterm';

    EntityCaption = 'Incoterm';
    EntitySetCaption = 'Incoterm';
    EntityName = 'IT_Incoterm';

    ODataKeyFields = SystemId;
    SourceTable = "Incoterm Method";
    Permissions = TableData "Incoterm Method" = R;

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
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}