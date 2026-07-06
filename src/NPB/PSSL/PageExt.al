pageextension 50216 "Sales Shipment Lines Ext" extends "Posted Sales Shipment Lines"
{
    layout
    {
        addafter("Unit of Measure Code")
        {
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
        addafter("Sell-to Customer No.")
        {
            field(GetNoSI; GetNoSI())
            {
                Caption = 'No SI';
                ApplicationArea = All;
            }
            field("Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
            }
            field(CustomerName; CustomerName)
            {
                Caption = 'Customer Name';
                ApplicationArea = All;
            }
            field(ExternalDocumentNo; ExternalDocumentNo)
            {
                Caption = 'External Document No.';
                ApplicationArea = All;
            }

            field(ParentCustomer; ParentCustomer)
            {
                Caption = 'Parent Customer';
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
            field("Shortcut Dimension 1 Code IT"; Rec."Shortcut Dimension 1 Code")
            {
                Caption = 'Global Dimension 1 Code';
                ApplicationArea = All;
            }
            field("Shortcut Dimension 2 Code IT"; Rec."Shortcut Dimension 2 Code")
            {
                Caption = 'Global Dimension 2 Code';
                ApplicationArea = All;
            }
            field("Area"; Rec."Area")
            {
                ApplicationArea = All;
            }
            field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
            {
                ApplicationArea = All;
            }
            field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
            {
                ApplicationArea = All;
            }
            field("Region Name"; RegionName)
            {
                ApplicationArea = All;
            }
            field("Item Group Code"; ItemGroupCode)
            {
                ApplicationArea = All;
            }



        }
    }
    var
        CustomerName: Text[250];
        Remark: Text[300];
        VehicleNo: Code[50];
        ContainerNo: Code[50];
        JenisKendaraan: Code[50];
        Expedisi: Code[100];
        Deskripsi: Text[300];
        ParentCustomer: Text[250];
        ExternalDocumentNo: code[50];
        DimSet: Record "Dimension Set Entry";
        RegionName: Text[50];
        ItemGroupCode: Text[50];

    trigger OnAfterGetRecord()
    var
        Customer: Record Customer;
        SalesShipHead: Record "Sales Shipment Header";
    begin
        If Customer.get(Rec."Sell-to Customer No.") then begin
            CustomerName := Customer.Name;
            ParentCustomer := Customer."Parent Cust Name";
        end else begin
            CustomerName := '';
            ParentCustomer := '';
        end;
        If SalesShipHead.get(Rec."Document No.") then begin
            Remark := SalesShipHead.Remark;
            VehicleNo := SalesShipHead."vehicle no.";
            ContainerNo := SalesShipHead."Container name";
            JenisKendaraan := SalesShipHead."jenis Kendaraan";
            Expedisi := SalesShipHead.Expedisi;
            Deskripsi := SalesShipHead.Description;
            ExternalDocumentNo := SalesShipHead."External Document No.";
        end else begin
            Remark := '';
            VehicleNo := '';
            ContainerNo := '';
            JenisKendaraan := '';
            Expedisi := '';
            Deskripsi := '';
        end;
        DimSet.Reset();
        DimSet.SetRange("Dimension Set ID", Rec."Dimension Set ID");
        DimSet.SetFilter("Dimension Code", 'ITEMGROUP');
        if DimSet.FindFirst() then ItemGroupCode := DimSet."Dimension Name" else ItemGroupCode := '';
        DimSet.Reset();
        DimSet.SetRange("Dimension Set ID", Rec."Dimension Set ID");
        DimSet.SetFilter("Dimension Code", 'REGION');
        if DimSet.FindFirst() then RegionName := DimSet."Dimension Name" else RegionName := '';
    end;

    local procedure GetNoSI() NoSI: Code[50];
    var
        SILine: Record "Sales Invoice Line";
    begin
        SILine.Reset();
        SILine.SetRange("Shipment No.", Rec."Document No.");
        if SILine.FindFirst() then exit(SILine."Document No.");
        exit('-');
    end;
}