codeunit 50206 "Post Warehouse Shipment IT"
{
    EventSubscriberInstance = StaticAutomatic;
    SingleInstance = true;
    Permissions = TableData "Sales Shipment Header" = m,
                  TableData "Sales Shipment Line" = m;

    trigger OnRun()
    begin
    end;

    var
        Expedisi: Code[100];
        JenisKendaraan: code[50];
        SJBP: Text[300];
        shipmentLineBuffer: Record "Sales Shipment Buffer" temporary;
        whShptHdr: Record "Warehouse Shipment Header";
        WhShptLine: Record "Warehouse Shipment Line";
        SalesShpHdr: Record "Sales Shipment Header";
        SalesShpLine: Record "Sales Shipment Line";

    [EventSubscriber(ObjectType::Codeunit, 5763, 'OnAfterCheckWhseShptLines', '', false, false)]
    procedure GetAdditionalDataWS(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line")
    begin
        whShptHdr.Get(WhseShptLine."No.");
        Expedisi := whShptHdr.Expedisi;
        JenisKendaraan := whShptHdr."Opsi Jenis Kendaraan";
        SJBP := whShptHdr.Description;
        if shipmentLineBuffer.IsTemporary then
            shipmentLineBuffer.DeleteAll;
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterSalesShptHeaderInsert', '', false, false)]
    procedure ModifyAdditionalDataDO(SalesShipmentHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header")
    begin
        SalesShpHdr.Get(SalesShipmentHeader."No.");
        SalesShpHdr.Expedisi := Expedisi;
        SalesShpHdr."Jenis Kendaraan" := JenisKendaraan;
        SalesShpHdr.Description := SJBP;
        SalesShpHdr.Modify;
    end;

    procedure PWSHeader(WSno: Code[20]; Description: Text[300]; Vehtyp: Code[50]; Expe: Code[100]; Contact: Text[50]; Phone: text[50])
    var
        PosWarShip: Record "Posted Whse. Shipment Header";
        PosWarShipLine: Record "Posted Whse. Shipment Line";
    begin
        PosWarShip.Reset();
        PosWarShip.SetRange("Whse. Shipment No.", WSno);
        if PosWarShip.FindLast() then begin
            PosWarShipLine.Reset();
            PosWarShipLine.SetRange("No.", PosWarShip."No.");
            if PosWarShipLine.FindFirst() then begin
                UpdateToTempt(WSno, PosWarShip."No.", PosWarShipLine."Posted Source No.", Description, Vehtyp, Expe);
                PosWarShip.Description := Description;
                PosWarShip."jenis Kendaraan" := Vehtyp;
                PosWarShip.Expedisi := Expe;
                PosWarShip.Contact := Contact;
                PosWarShip."Phone No" := Phone;
                PosWarShip.Modify();
            end;
        end;
    end;

    procedure UpdateToTempt(WSno: Code[50]; PWSno: Code[50]; DOno: Code[50]; Description: Text[300]; Vehtyp: Code[50]; Expe: Code[100])
    var
        TemptT: Record "IT Tempt Table";
    begin
        TemptT.Reset();
        TemptT.SetRange("No WS", WSno);
        TemptT.SetRange("No PWS", PWSno);
        TemptT.SetRange("No DO", DOno);
        if TemptT.FindFirst() then
            exit
        else begin
            TemptT.Init();
            TemptT."No WS" := WSno;
            TemptT."No PWS" := PWSno;
            TemptT."No DO" := DOno;
            TemptT.SJBP := Description;
            TemptT."Jenis Kendaraan" := Vehtyp;
            TemptT.Expedisi := Expe;
            TemptT.Insert();
        end;
    end;

    procedure PWRHeader(WRno: Code[20]; Contact: Text[50]; Phone: text[50])
    var
        PosWarReceipt: Record "Posted Whse. Receipt Header";
        PosWarReceiptLine: Record "Posted Whse. Receipt Line";
    begin
        PosWarReceipt.Reset();
        PosWarReceipt.SetRange("Whse. Receipt No.", WRno);
        if PosWarReceipt.FindLast() then begin
            PosWarReceipt.Contact := Contact;
            PosWarReceipt."Phone No" := Phone;
            PosWarReceipt.Modify();
        end;
    end;

}

