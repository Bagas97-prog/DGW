reportextension 50202 MyExtension extends "Report Post Whse. Shipment"
{
    dataset
    {
        add("Posted Whse. Shipment Header")
        {
            column(ShiptoName; GetLocationDetail('ShiptoName')) { }
            column(ShiptoAddress; GetLocationDetail('ShiptoAddress')) { }
            column(ShiptoContact; GetLocationDetail('ShiptoContact')) { }
            column(ShiptoPhoneNo; GetLocationDetail('ShiptoPhoneNo')) { }
            column(Expedisi; Expedisi) { }
            column(jenis_Kendaraan; "jenis Kendaraan") { }
            column(SJBP; Description) { }
            column(GetSourceNo; GetSourceNo("Posted Whse. Shipment Header"."No.")) { }
            column(Contact; Contact) { }
            column(Phone_No; "Phone No") { }
        }
        add("Posted Whse. Shipment Line")
        {
            column(Quantity_IT; Quantity) { }
            column(Unit_of_Measure_Code_IT; "Unit of Measure Code") { }
            column(Source_Line_No_; "Source Line No.") { }
            column(Source_No_; "Source No.") { }
            column(Lot_No_; GetLotNo("Posted Source No.", "Item No.", "Location Code")) { }
        }
    }
    var
        ShiptoName: Text[200];
        ShiptoAddress: Text[200];
        ShiptoPhoneNo: Text[200];
        ShiptoContact: Text[200];

    local procedure GetLocationDetail(Type: Text) ShiptoName: Text[200]
    var
        location: Record Location;
        PWSL: Record "Posted Whse. Shipment Line";
        TS: Record "Transfer Shipment Header";
    begin
        PWSL.Reset();
        PWSL.SetRange("No.", "Posted Whse. Shipment Header"."No.");
        if PWSL.FindFirst() then begin
            if PWSL."Posted Source Document" = Enum::"Warehouse Shipment Posted Source Document"::"Posted Transfer Shipment" then begin
                TS.Reset();
                TS.SetRange(TS."No.", PWSL."Posted Source No.");
                if TS.FindFirst() then begin
                    location.Reset();
                    location.Get(TS."Transfer-to Code");
                    ShiptoName := location.Name;
                    ShiptoAddress := location.Address;
                    ShiptoPhoneNo := location."Phone No.";
                    ShiptoContact := location.Contact;
                    if Type = 'ShiptoName' then exit(ShiptoName);
                    if Type = 'ShiptoAddress' then exit(ShiptoAddress);
                    if Type = 'ShiptoPhoneNo' then exit(ShiptoPhoneNo);
                    if Type = 'ShiptoContact' then exit(ShiptoContact);
                end;
            end;
        end;
    end;



    local procedure GetLotNo(no: code[50]; itemno: code[20]; location: Code[50]): Text[1000]
    var
        CRLF: Text[2];
        typehelper: Codeunit "Type Helper";
        _ILE: Record "Item Ledger Entry";
        result: Text[1000];
    begin
        result := '';
        crlf := typehelper.CRLFSeparator();
        _ILE.Reset();
        _ILE.SetRange("Document No.", no);
        _ILE.SetRange("Item No.", itemno);
        _ILE.SetRange("Location Code", location);
        _ILE.SetRange("Document Line No.", "Posted Whse. Shipment Line"."Source Line No.");
        _ILE.SetFilter("Lot No.", '<>%1', '');
        if _ILE.FindSet() then begin
            repeat
                result := result + _ILE."Lot No." + CRLF;
            until _ile.Next = 0;
        end;
        exit(result);
    end;

    local procedure GetSourceNo(NoPWS: Code[50]): Code[20];
    var
        PWSL: Record "Posted Whse. Shipment Line";
        TS: Record "Transfer Shipment Header";
    begin
        PWSL.Reset();
        PWSL.SetRange("No.", "Posted Whse. Shipment Header"."No.");
        if PWSL.FindFirst() then exit(PWSL."Source No.");
    end;
}