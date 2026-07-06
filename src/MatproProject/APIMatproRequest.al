page 50270 "API Matpro Request"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'Matpro';
    EntitySetName = 'Matpro_Request';
    EntityCaption = 'Matpro_Request';
    EntitySetCaption = 'Matpro_Request';
    EntityName = 'Matpro_Request';

    ODataKeyFields = SystemId;
    SourceTable = "Matpro Request";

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
                field("matproRequestNo"; Rec."Matpro Request No")
                {
                    ApplicationArea = All;
                }
                field("matproRequestLineNo"; Rec."Matpro Request Line No")
                {
                    ApplicationArea = All;
                }
                field(PIC; Rec.PIC)
                {
                    ApplicationArea = All;
                }
                field("profitCenter"; Rec."Profit Center")
                {
                    ApplicationArea = All;
                }
                field(sku; Rec.SKU)
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("quantitySO"; Rec."Quantity SO")
                {
                    ApplicationArea = All;
                }
                field("quantityShipped"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                }
                field(quantityReceived; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("remainingQuantity"; Rec."Remaining Quantity")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}