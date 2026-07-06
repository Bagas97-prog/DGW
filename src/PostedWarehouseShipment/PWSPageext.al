pageextension 50209 "Posted Whse. Head Ext" extends "Posted Whse. Shipment"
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
    }
    actions
    {
        addafter("&Print_Promoted")
        {
            group(Cikande)
            {
                actionref("&Print_Promoted_Cikande"; PrintCikande) { }
            }

        }
        addafter("&Print")
        {
            action(PrintCikande)
            {
                Caption = 'Print';
                Image = Print;
                ApplicationArea = All;

                trigger OnAction()
                var
                    ReportLayoutSelection: Record "Report Layout Selection";
                    PWS: Record "Posted Whse. Shipment Header";
                begin
                    ReportLayoutSelection.SetTempLayoutSelected('PWS Cikande');
                    PWS.SetRange("No.", Rec."No.");
                    PWS.FindFirst();
                    Report.RunModal(
                        Report::"Report Post Whse. Shipment",
                        true,
                        true,
                        PWS
                    );
                end;
            }
        }
    }
}