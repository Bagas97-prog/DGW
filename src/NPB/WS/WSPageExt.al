pageextension 50205 "Warehouse Shipment Ext" extends "Warehouse Shipment"
{
    layout
    {
        modify("vehicle no.") { Visible = false; }
        modify("Container Name") { Visible = false; }
        addafter(General)
        {
            group(AdditionalData)
            {
                Caption = 'Additional Data';
                field("No Kendaraan"; Rec."vehicle no.")
                {
                    Caption = 'No Kendaraan';
                    ApplicationArea = All;
                }
                field("No Container"; Rec."Container Name")
                {
                    Caption = 'No Container';
                    ApplicationArea = All;
                }

                field("jenis Kendaraan"; Rec."Opsi Jenis Kendaraan")
                {
                    Caption = 'Jenis Kendaraan';
                    ApplicationArea = All;
                }
                field(Expedisi; Rec.Expedisi)
                {
                    Caption = 'Expedisi';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'SJBP Number';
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
        modify("P&ost Shipment")
        {
            trigger OnAfterAction()
            var
                PostWS: Codeunit "Post Warehouse Shipment IT";
            begin
                PostWS.PWSHeader(rec."No.", rec.Description, rec."Opsi Jenis Kendaraan", rec.Expedisi, rec.Contact, rec."Phone No");
            end;
        }
        modify("Post and &Print")
        {
            trigger OnAfterAction()
            var
                PostWS: Codeunit "Post Warehouse Shipment IT";
            begin
                PostWS.PWSHeader(rec."No.", rec.Description, rec."Opsi Jenis Kendaraan", rec.Expedisi, rec.Contact, rec."Phone No");
            end;
        }
    }
}