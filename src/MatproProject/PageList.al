page 50268 "Matpro Request"
{
    Caption = 'Matpro Request';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Matpro Request";
    InsertAllowed = True;
    DeleteAllowed = True;
    ModifyAllowed = True;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Matpro Request No"; Rec."Matpro Request No")
                {
                    ApplicationArea = All;
                }
                field("Matpro Request Line No"; Rec."Matpro Request Line No")
                {
                    Caption = 'Line No';
                    ApplicationArea = All;
                }
                field(PIC; Rec.PIC)
                {
                    ApplicationArea = All;
                }
                field("Profit Center"; Rec."Profit Center")
                {
                    ApplicationArea = All;
                }
                field(SKU; Rec.SKU)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ApplicationArea = All;
                }
                field("Quantity SO"; Rec."Quantity SO")
                {
                    ApplicationArea = All;
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}