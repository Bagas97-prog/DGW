// report 50201 "DO"
// {
//     DefaultLayout = RDLC;
//     RDLCLayout = './Rdlc/DO.rdl';
//     Caption = 'DO';
//     WordMergeDataItem = "Sales Shipment Header";
//     dataset
//     {
//         dataitem("Sales Shipment Header"; "Sales Shipment Header")
//         {
//             column(No_DO; "No.") { }
//             column(External_Document_No_; "External Document No.") { }
//             column(Order_Date; "Order Date") { }
//             column(Posting_Date; "Posting Date") { }
//             column(Order_No_; "Order No.") { }
//             column(Your_Reference; "Your Reference") { }
//             column(Sell_to_Customer_Name; "Sell-to Customer Name") { }
//             column(Ship_to_Name; "Ship-to Name") { }
//             column(Ship_to_Address; "Ship-to Address") { }
//             column(Ship_to_Contact; "Ship-to Contact") { }
//             column(Sell_to_Phone_No_; "Sell-to Phone No.") { }
//             column(Location_Code; "Location Code") { }
//             column(Remark; Remark) { }
//             column(DescriptionHead; Description) { }
//             column(Expedisi; Expedisi) { }
//             column(jenis_Kendaraan; "jenis Kendaraan") { }
//             column(Vehicle_no; "Vehicle no") { }
//             column(Container_no; "Container no") { }
//             column(Today; workdate()) { }
//             column(Location_Name; Location_Name) { }
//             column(Location_Address; Location_Address) { }
//             column(Location_Address2; Location_Address2) { }
//             dataitem("Company Information"; "Company Information")
//             {
//                 column(Name; Name) { }
//                 column(Address; Address) { }
//                 column(City; City) { }
//                 column(Phone_No_; "Phone No.") { }
//             }
//             dataitem("Sales Shipment Line"; "Sales Shipment Line")
//             {
//                 DataItemLink = "Document No." = field("No.");
//                 DataItemLinkReference = "Sales Shipment Header";
//                 DataItemTableView = where(Description = filter(<> ''));
//                 column(hitung; hitung()) { }
//                 column(No_; "No.") { }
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
//                 // ------------------------------------------------------
//                 baseuom: Decimal;
//                 itemuom: Record "Item Unit of Measure";
//             begin
//                 if LocationRec.Get("Location Code") then begin
//                     Location_Name := LocationRec.Name;
//                     Location_Address := LocationRec.Address;
//                     Location_Address2 := LocationRec."Address 2";
//                 end else begin
//                     Location_Name := '';
//                     Location_Address := '';
//                     Location_Address2 := '';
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
//         if "Sales Shipment Line"."QTY PCS" > 0 then UOMPCS := 'PCS';
//         ItemUom.Reset();
//         ItemUom.SetRange("Item No.", "Sales Shipment Line"."No.");
//         ItemUom.SetRange(Code, "Sales Shipment Line"."UOM BOX/JAR/DRUM");
//         if ItemUom.FindFirst() then hitungSaja := ItemUom."Qty. per Unit of Measure" * "Sales Shipment Line"."QTY BOX/JAR/DRUM";
//         ItemUom.Reset();
//         ItemUom.SetRange("Item No.", "Sales Shipment Line"."No.");
//         ItemUom.SetFilter(Code, 'PCS');
//         if ItemUom.FindFirst() then hitungSaja := hitungSaja + (ItemUom."Qty. per Unit of Measure" * "Sales Shipment Line"."QTY PCS");
//         if hitungSaja > 0 then hitungUom := "Sales Shipment Line"."Unit of Measure Code";
//         exit(hitungSaja)
//     end;

//     var
//         Location_Name: Text[100];
//         Location_Address: Text[100];
//         Location_Address2: Text[100];
//         hitungSaja: Decimal;
//         hitungUom: Code[10];
//         UOMPCS: Code[10];
//         CustomerName: Text[100];
// }