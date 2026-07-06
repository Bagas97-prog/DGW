page 50233 "Posted Whse. Shipment Lines IT"
{
    Caption = 'Posted Whse. Shipment Lines';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Posted Whse. Shipment Line";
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
                    Caption = 'Document No.';
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field(VehicleNo; VehicleNo)
                {
                    Caption = 'No Pol';
                    ApplicationArea = All;
                }
                field(JenisKendaraan; JenisKendaraan)
                {
                    Caption = 'Jenis Kendaraan';
                    ApplicationArea = All;
                }
                field(ContainerNo; ContainerNo)
                {
                    Caption = 'No Container';
                    ApplicationArea = All;
                }
                field(Expedisi; Expedisi)
                {
                    ApplicationArea = All;
                }
                field(Deskripsi; Deskripsi)
                {
                    Caption = 'No SJBP';
                    ApplicationArea = All;
                }
                field(Remark; Remark)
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
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'From Location';
                    ApplicationArea = All;
                }
                field("Destination No."; Rec."Destination No.")
                {
                    Caption = 'To Location';
                    ApplicationArea = All;
                }

                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Qty NPB1"; Rec."Qty NPB1")
                {
                    ApplicationArea = All;
                }
                field("UOM NPB1"; Rec."UOM NPB1")
                {
                    ApplicationArea = All;
                }
                field("Qty NPB2"; Rec."Qty NPB2")
                {
                    ApplicationArea = All;
                }
                field("UOM NPB2"; Rec."UOM NPB2")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        Remark: Text[300];
        VehicleNo: Code[50];
        ContainerNo: Code[50];
        JenisKendaraan: Code[50];
        Expedisi: Code[100];
        Deskripsi: Text[300];

    trigger OnAfterGetRecord()
    var
        PostWhseHead: Record "Posted Whse. Shipment Header";
    begin
        If PostWhseHead.get(Rec."No.") then begin
            Remark := PostWhseHead.Remark;
            VehicleNo := PostWhseHead."vehicle no.";
            ContainerNo := PostWhseHead."Container name";
            JenisKendaraan := PostWhseHead."jenis Kendaraan";
            Expedisi := PostWhseHead.Expedisi;
            Deskripsi := PostWhseHead.Description;
        end else begin
            Remark := '';
            VehicleNo := '';
            ContainerNo := '';
            JenisKendaraan := '';
            Expedisi := '';
            Deskripsi := '';
        end;
    end;
}