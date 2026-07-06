page 50223 "Incoterm IT"
{
    Caption = 'Incoterm';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Incoterm IT";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}