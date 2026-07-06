page 50210 Expedisi
{
    Caption = 'Expedisi';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = Expedisi;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Expedisi Code"; Rec."Expedisi Code")
                {
                    ApplicationArea = All;
                }
                field("Expedisi Name"; Rec."Expedisi Name")
                {
                    ApplicationArea = All;
                }
                field(Contact; Rec.Contact)
                {
                    ApplicationArea = All;
                }
                field("Phone No"; Rec."Phone No")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}