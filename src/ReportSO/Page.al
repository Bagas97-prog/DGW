page 50215 "Report Sales Order Progress"
{
    Caption = 'Report Sales Order Progress';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Report Sales Order Progress";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Customer No"; Rec."Customer No")
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Item No"; Rec."Item No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }

                field("SO Number"; Rec."SO Number")
                {
                    ApplicationArea = All;
                }
                field("SO Line No."; Rec."SO Line No.")
                {
                    ApplicationArea = All;
                }
                field("SO Quantity"; Rec."SO Quantity")
                {
                    ApplicationArea = All;
                }
                field("SO Value"; Rec."SO Value")
                {
                    ApplicationArea = All;
                }
                field("DO Number"; Rec."DO Number")
                {
                    ApplicationArea = All;
                }
                field("DO Quantity"; Rec."DO Quantity")
                {
                    ApplicationArea = All;
                }
                field("Invoice Number"; Rec."Invoice Number")
                {
                    ApplicationArea = All;
                }
                field("Invoice Quantity"; Rec."Invoice Quantity")
                {
                    ApplicationArea = All;
                }
                field("Invoice Value"; Rec."Invoice Value")
                {
                    ApplicationArea = All;
                }
                field("Invoice Discount %"; Rec."Invoice Discount %")
                {
                    ApplicationArea = All;
                }
                field("Invoice Discount Amount"; Rec."Invoice Discount Amount")
                {
                    ApplicationArea = All;
                }
                // field("Outstanding Shipment Quantity"; Rec."Outstanding Shipment Quantity")
                // {
                //     ApplicationArea = All;
                // }
                // field("Outstanding Invoice Quantity"; Rec."Outstanding Invoice Quantity")
                // {
                //     ApplicationArea = All;
                // }
                // field("Outstanding Invoice Value"; Rec."Outstanding Invoice Value")
                // {
                //     ApplicationArea = All;
                // }
                // field("Total Discount"; Rec."Total Discount")
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Generate Report")
            {
                ApplicationArea = All;
                Caption = 'Filter Sales Orders';
                Image = Action;
                trigger OnAction()
                var
                    RequestPage: Page "Report SO Request Page";
                begin
                    RequestPage.RunModal();
                end;
            }
        }
    }
    // trigger OnOpenPage()
    // var
    //     SOReport: Record "Report SO";
    // begin
    //     if rec.Type = 'Initial Entry' then begin
    //         SOReport.Reset();
    //         SOReport.SetRange("SO Number", rec."SO Number");
    //         SOReport.SetRange("SO Line No.", rec."SO Line No.");
    //         if SOReport.FindSet() then begin
    //             repeat
    //                 rec."Outstanding Invoice Quantity" += SOReport."Invoice Quantity";
    //                 rec."Outstanding Invoice Value" += SOReport."Invoice Value";
    //                 rec."Total Discount" += SOReport."Invoice Discount Amount";
    //                 rec."Outstanding Shipment Quantity" += SOReport."DO Quantity";
    //             until SOReport.Next() = 0;
    //             rec."Outstanding Invoice Quantity" := rec."SO Quantity" - rec."Outstanding Invoice Quantity";
    //             rec."Outstanding Invoice Value" := rec."SO Value" - (rec."Outstanding Invoice Value" + rec."Total Discount");
    //             rec."Outstanding Shipment Quantity" := rec."SO Quantity" - rec."Outstanding Shipment Quantity";
    //             rec.Modify();
    //         end;
    //     end;
    // end;

}