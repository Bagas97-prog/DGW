page 50209 "DO Report"
{
    Caption = 'DO Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "DO Report";
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Shipment Posting Date"; Rec."Shipment Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Sell-To Customer Name"; Rec."Sell-To Customer Name")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Quantity PO L/Kg"; Rec."Quantity PO L/Kg")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Invoice No"; Rec."Invoice No")
                {
                    ApplicationArea = All;
                }
                field("Shipment No (DO/WS)"; Rec."Shipment No (DO/WS)")
                {
                    ApplicationArea = All;
                }
                field("Jenis Transportasi"; Rec."Jenis Transportasi")
                {
                    ApplicationArea = All;
                }
                field("No-Pol-Ctn"; Rec."No-Pol-Ctn")
                {
                    ApplicationArea = All;
                }
                field(Expedisi; Rec.Expedisi)
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1"; Rec."Global Dimension 1")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2"; Rec."Global Dimension 2")
                {
                    ApplicationArea = All;
                }
                field("Parent Customer Name"; Rec."Parent Customer Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        PSS: Record "Sales Shipment Header";
        PSSL: Record "Sales Shipment Line";
        Customer: Record Customer;
        PSIL: Record "Sales Invoice Line";

        PK: Integer;
        DR: Record "DO Report";
    begin
        PK := 0;
        DR.DeleteAll();
        PSSL.Reset();
        PSSL.SetFilter(Quantity, '>0');
        if PSSL.FindSet() then begin
            repeat
                DR.Init();
                PK += 1;
                DR.PK := PK;
                DR."Shipment Posting Date" := PSSL."Posting Date";
                DR.Description := PSSL.Description;
                DR."Quantity PO L/Kg" := PSSL.Quantity;
                DR."Location Code" := PSSL."Location Code";
                DR."Shipment No (DO/WS)" := PSSL."Document No.";
                DR."Global Dimension 1" := PSSL."Shortcut Dimension 1 Code";
                DR."Global Dimension 2" := PSSL."Shortcut Dimension 2 Code";
                PSS.Reset();
                PSS.SetRange("No.", PSSL."Document No.");
                if PSS.FindFirst() then begin
                    DR."Sell-To Customer Name" := PSS."Sell-to Customer Name";
                    Dr."External Document No." := PSS."External Document No.";
                    DR."Jenis Transportasi" := PSS."jenis Kendaraan";
                    DR."No-Pol-Ctn" := PSS."vehicle no.";
                    DR.Expedisi := PSS.Expedisi;
                end
                else begin
                    DR."Sell-To Customer Name" := '';
                    Dr."External Document No." := '';
                    DR."Jenis Transportasi" := '';
                    DR."No-Pol-Ctn" := '';
                    DR.Expedisi := '';
                end;
                Customer.Reset();
                Customer.SetRange("No.", PSSL."Sell-to Customer No.");
                if Customer.FindFirst() then
                    DR."Parent Customer Name" := Customer."Parent Cust Name"
                else
                    DR."Parent Customer Name" := '';
                PSIL.Reset();
                PSIL.SetRange("Shipment No.", PSSL."Document No.");
                PSIL.SetRange("Shipment Line No.", PSSL."Line No.");
                if PSIL.FindFirst() then
                    DR."Invoice No" := PSIL."Document No."
                else
                    DR."Invoice No" := '';
                DR.Insert();
            until PSSL.Next() = 0;
        end;
    end;
}