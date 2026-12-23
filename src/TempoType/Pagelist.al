page 50226 "Tempo Type"
{
    Caption = 'Tempo Type';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Tempo Type";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Tempo Type"; Rec."Tempo Type")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}