page 50281 "API IT Country"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_Country';

    EntityCaption = 'Country';
    EntitySetCaption = 'Country';
    EntityName = 'IT_Country';

    ODataKeyFields = SystemId;
    SourceTable = "Country/Region";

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
            }
        }
    }
}