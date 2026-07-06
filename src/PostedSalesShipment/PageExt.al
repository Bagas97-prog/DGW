pageextension 50212 "Posted Sales Shipments Ext" extends "Posted Sales Shipments"
{
    layout
    {
        addafter("No.")
        {
            field(GetNoSI; GetNoSI())
            {
                Caption = 'No SI';
                ApplicationArea = All;
            }
        }
        addafter("Sell-to Customer Name")
        {
            field("Ship-to Address"; Rec."Ship-to Address")
            {
                ApplicationArea = All;
            }
        }
    }
    local procedure GetNoSI() NoSI: Code[50];
    var
        SILine: Record "Sales Invoice Line";
    begin
        SILine.Reset();
        SILine.SetRange("Shipment No.", Rec."No.");
        if SILine.FindFirst() then exit(SILine."Document No.");
        exit('-');
    end;
}