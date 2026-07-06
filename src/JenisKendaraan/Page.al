page 50246 "Jenis Kendaraan"
{
    Caption = 'Jenis Kendaraan';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Jenis Kendaraan";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Jenis Kendaraan Code"; Rec."Jenis Kendaraan Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}