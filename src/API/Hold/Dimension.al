page 50258 "API IT Dimension DP"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'Dimension';

    EntityCaption = 'Dimension';
    EntitySetCaption = 'Dimension';
    EntityName = 'Dimension';

    ODataKeyFields = SystemId;
    SourceTable = "Dimension Value";

    Extensible = false;
    DelayedInsert = true;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'System Id';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    Caption = 'Sytem Created At';
                }
                field("DimensionCode"; Rec."Dimension Code")
                {
                    ApplicationArea = All;
                }

                field(Code; Rec.Code)
                {
                    Caption = 'Code';
                }
                field(Name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field("BranchPhoneNo"; Rec."Branch Phone No")
                {
                    Caption = 'Branch Phone No';
                }
            }
        }
    }
}