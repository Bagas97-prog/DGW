pageextension 50228 "Warehouse Receipt Ext" extends "Warehouse Receipt"
{
    layout
    {
        addafter("External Document Number")
        {
            field(Contact; Rec.Contact)
            {
                Caption = 'Contact (Cikande)';
                ApplicationArea = All;
            }
            field("Phone No"; Rec."Phone No")
            {
                Caption = 'Phone No (Cikande)';
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        modify("Post Receipt")
        {
            trigger OnAfterAction()
            var
                PostWS: Codeunit "Post Warehouse Shipment IT";
            begin
                PostWS.PWRHeader(rec."No.", rec.Contact, rec."Phone No");
            end;
        }
        modify("Post and &Print")
        {
            trigger OnAfterAction()
            var
                PostWS: Codeunit "Post Warehouse Shipment IT";
            begin
                PostWS.PWRHeader(rec."No.", rec.Contact, rec."Phone No");
            end;
        }
        modify("Post and Print P&ut-away")
        {
            trigger OnAfterAction()
            var
                PostWS: Codeunit "Post Warehouse Shipment IT";
            begin
                PostWS.PWRHeader(rec."No.", rec.Contact, rec."Phone No");
            end;
        }
    }
}