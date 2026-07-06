page 50208 "Shipment Report"
{
    Caption = 'Shipment Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Shipment Report";
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                }
                field("Whse. Shipment No."; Rec."Whse. Shipment No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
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
                field("Unit of Meassure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                }
                field("Container Name"; Rec."Container Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        SR: Record "Shipment Report";
        PWS: Record "Posted Whse. Shipment Header";
        PWSL: Record "Posted Whse. Shipment Line";
        PK: Integer;
    begin
        SR.DeleteAll();
        PWSL.Reset();
        PK := 0;
        if PWSL.FindSet() then begin
            repeat
                SR.Init();
                PK += 1;
                SR.PK := PK;
                SR."No." := PWSL."No.";
                SR."Item No." := PWSL."Item No.";
                SR.Description := PWSL.Description;
                SR.Quantity := PWSL.Quantity;
                SR."Unit of Measure Code" := PWSL."Unit of Measure Code";
                SR."Source No." := PWSL."Source No.";
                PWS.Reset();
                PWS.SetRange("No.", PWSL."No.");
                if PWS.FindFirst() then begin
                    SR."Whse. Shipment No." := PWS."Whse. Shipment No.";
                    SR."Assigned User ID" := PWS."Assigned User ID";
                    SR."No. Series" := PWS."No. Series";
                    SR."Vehicle No." := PWS."Vehicle no";
                    SR."Container Name" := PWS."Container no";
                end;
                SR.Insert();
            until PWSL.Next() = 0;
        end;
    end;
}