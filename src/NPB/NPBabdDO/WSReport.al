// report 50200 "NPB"
// {
//     DefaultLayout = RDLC;
//     RDLCLayout = './Rdlc/NPB.rdl';
//     Caption = 'NPB';
//     WordMergeDataItem = "Warehouse Shipment Header";
//     dataset
//     {
//         dataitem("Warehouse Shipment Header"; "Warehouse Shipment Header")
//         {
//             column(No_; "No.") { }
//             column(External_Document_No_; "External Document No.") { }
//             column(Shipping_Agent_Code; "Shipping Agent Code") { }
//             column(Location_Code; "Location Code") { }
//             column(Assigned_User_ID; "Assigned User ID") { }
//             column(DescriptionHead; Description) { }
//             column(Remark; Remark) { }
//             column(Vehicle_no; "Vehicle no") { }
//             column(Container_no; "Container no") { }
//             column(jenis_Kendaraan; "jenis Kendaraan") { }
//             column(Expedisi; Expedisi) { }
//             column(Today; workdate()) { }
//             column(Location_Name; Location_Name) { }
//             column(Location_Phone_No; Location_Phone_No) { }
//             column(ShippingAgentName; ShippingAgentName) { }
//             column(SourceNo; SourceNo) { }
//             column(ShipTo; ShipTo) { }
//             column(CustomerName; CustomerName) { }
//             dataitem("Company Information"; "Company Information")
//             {
//                 column(Name; Name) { }
//                 column(Address; Address) { }
//                 column(City; City) { }
//                 column(Phone_No_; "Phone No.") { }
//             }

//             dataitem("Warehouse Shipment Line"; "Warehouse Shipment Line")
//             {
//                 DataItemLink = "No." = field("No.");
//                 DataItemLinkReference = "Warehouse Shipment Header";
//                 DataItemTableView = where(Description = filter(<> ''));
//                 column(hitung; hitung()) { }
//                 column(Item_No_; "Item No.") { }
//                 column(Description; Description) { }
//                 column(QTY_BOX_JAR_DRUM; "QTY BOX/JAR/DRUM") { }
//                 column(UOM_BOX_JAR_DRUM; "UOM BOX/JAR/DRUM") { }
//                 column(QTY_PCS; "QTY PCS") { }
//                 column(UOMPCS; UOMPCS) { }
//                 column(Unit_of_Measure_Code; "Unit of Measure Code") { }
//                 column(hitungUom; hitungUom) { }
//             }

//             trigger OnAfterGetRecord()
//             var
//                 LocationRec: Record Location;
//                 ShippingAgent: Record "Shipping Agent";
//                 WarehouseShipmentLine: Record "Warehouse Shipment Line";
//                 SO: Record "Sales Header";
//                 // ------------------------------------------------------
//                 baseuom: Decimal;
//                 itemuom: Record "Item Unit of Measure";
//             begin
//                 if LocationRec.Get("Location Code") then begin
//                     Location_Name := LocationRec.Name;
//                     Location_Phone_No := LocationRec."Phone No.";
//                 end else begin
//                     Location_Name := '';
//                     Location_Phone_No := '';
//                 end;
//                 if ShippingAgent.Get("Shipping Agent Code") then begin
//                     ShippingAgentName := ShippingAgent.Name;
//                 end else begin
//                     ShippingAgentName := '';
//                 end;
//                 WarehouseShipmentLine.Reset();
//                 WarehouseShipmentLine.SetRange("No.", "No.");
//                 if WarehouseShipmentLine.FindFirst() then begin
//                     SourceNo := WarehouseShipmentLine."Source No.";
//                 end else begin
//                     SourceNo := '';
//                 end;
//                 SO.Reset();
//                 SO.SetRange("No.", SourceNo);
//                 if SO.FindFirst() then begin
//                     ShipTo := SO."Ship-to Address";
//                     CustomerName := SO."Sell-to Customer Name";
//                 end;
//             end;
//         }
//     }

//     procedure hitung(): Decimal
//     var
//         ItemUom: Record "Item Unit of Measure";
//     begin
//         UOMPCS := '';
//         hitungSaja := 0;
//         hitungUom := '';
//         if "Warehouse Shipment Line"."QTY PCS" > 0 then UOMPCS := 'PCS';
//         ItemUom.Reset();
//         ItemUom.SetRange("Item No.", "Warehouse Shipment Line"."Item No.");
//         ItemUom.SetRange(Code, "Warehouse Shipment Line"."UOM BOX/JAR/DRUM");
//         if ItemUom.FindFirst() then hitungSaja := ItemUom."Qty. per Unit of Measure" * "Warehouse Shipment Line"."QTY BOX/JAR/DRUM";
//         ItemUom.Reset();
//         ItemUom.SetRange("Item No.", "Warehouse Shipment Line"."Item No.");
//         ItemUom.SetFilter(Code, 'PCS');
//         if ItemUom.FindFirst() then hitungSaja := hitungSaja + (ItemUom."Qty. per Unit of Measure" * "Warehouse Shipment Line"."QTY PCS");
//         if hitungSaja > 0 then hitungUom := "Warehouse Shipment Line"."Unit of Measure Code";
//         exit(hitungSaja)
//     end;

//     var
//         Location_Name: Text[100];
//         Location_Phone_No: Text[30];
//         ShippingAgentName: Text[50];
//         SourceNo: Code[20];
//         hitungSaja: Decimal;
//         hitungUom: Code[10];
//         UOMPCS: Code[10];
//         ShipTo: Text[100];
//         CustomerName: Text[100];
// }

