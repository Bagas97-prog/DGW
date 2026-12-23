page 50269 "API Matpro Item"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'Matpro';
    EntitySetName = 'Matpro_Items';
    EntityCaption = 'Matpro_Item';
    EntitySetCaption = 'Matpro_Items';
    EntityName = 'Matpro_Item';

    ODataKeyFields = SystemId;
    SourceTable = Item;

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
                field(no; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                }
                field("baseUOM"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field("Harga"; Rec."Harga Matpro (Est)")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.SetRange(Blocked, false);
        Rec.SetRange("Matpro Bundling", false);
        Rec.SetFilter("Inventory Posting Group", 'MATPRO');
        Rec.SetFilter("Gen. Prod. Posting Group", 'MATPRO');
    end;
}