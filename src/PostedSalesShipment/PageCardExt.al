pageextension 50207 "Posted Sales Shipment Ext" extends "Posted Sales Shipment"
{
    layout
    {
        modify("vehicle no.") { Visible = false; }
        modify("Container Name") { Visible = false; }
        addafter(General)
        {
            group(AdditionalData)
            {
                Editable = false;
                Caption = 'Additional Data';
                field("vehicle no. IT"; Rec."vehicle no.")
                {
                    Caption = 'No Kendaraan';
                    ApplicationArea = All;
                }
                field("jenis Kendaraan"; Rec."jenis Kendaraan")
                {
                    Caption = 'Jenis Kendaraan';
                    ApplicationArea = All;
                }
                field("Container Name_IT"; Rec."Container Name")
                {
                    Caption = 'No Container';
                    ApplicationArea = All;
                }
                field(Expedisi; Rec.Expedisi)
                {
                    Caption = 'Expedisi';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        Rec."Container Name" := Rec.Expedisi;
                    end;
                }
                field(Description; Rec.Description)
                {
                    Caption = 'No SJBP';
                    ApplicationArea = All;
                }
            }
        }
    }
    // actions
    // {
    //     addafter("&Print_Promoted")
    //     {
    //         actionref("Print"; "BPrint")
    //         {
    //         }
    //     }
    //     addafter("&Print")
    //     {
    //         action(BPrint)
    //         {
    //             Caption = 'Print DO';
    //             ApplicationArea = All;
    //             Image = Print;
    //             trigger OnAction()
    //             var
    //                 PSS: Record "Sales Shipment Header";
    //             begin
    //                 PSS.SetRange("No.", Rec."No.");
    //                 PSS.FindFirst();
    //                 Report.Run(50201, true, true, PSS);
    //             end;
    //         }
    //     }
    //     // modify("&Print")
    //     // {
    //     //     trigger OnBeforeAction()
    //     //     var
    //     //         PSS: Record "Sales Shipment Header";
    //     //     begin
    //     //         PSS.SetRange("No.", Rec."No.");
    //     //         PSS.FindFirst();
    //     //         Report.Run(50201, true, true, PSS);
    //     //     end;
    //     // }
    // }
}