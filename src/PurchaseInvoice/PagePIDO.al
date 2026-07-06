page 50212 "Purchase Invoice DO List"
{
    PageType = ListPart;
    SourceTable = "Purchase Invoice DO List";
    // UsageCategory = Lists;
    ApplicationArea = All;
    InsertAllowed = false;
    DeleteAllowed = true;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No PI"; rec."No PI")
                {
                    Editable = false;
                }
                field("Line No"; rec."Line No")
                {
                    Editable = false;
                }
                field("No DO"; rec."No DO")
                {
                    Editable = false;
                }
                field("DO Date"; rec."DO Date")
                {
                    Editable = false;
                }
            }
        }
    }
}
