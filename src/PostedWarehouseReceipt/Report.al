// report 50204 "Warehouse Receipt IT"
// {
//     DefaultLayout = RDLC;
//     RDLCLayout = './Rdlc/WarehouseReceipt.rdl';
//     Caption = 'Warehouse Receipt';
//     dataset
//     {
//         dataitem("Posted Whse. Receipt Header"; "Posted Whse. Receipt Header")
//         {
//             column(No_; "No.") { }
//             column(Vendor_Shipment_No_; "Vendor Shipment No.") { }
//             column(Posting_Date; "Posting Date") { }
//             column(Location_Code; "Location Code") { }
//             column(Location_Name; LocationName) { }
//             column(From; From) { }

//             dataitem("Company Information"; "Company Information")
//             {
//                 column(Name; Name) { }
//                 column(Address; Address) { }
//             }
//             dataitem("Posted Whse. Receipt Line"; "Posted Whse. Receipt Line")
//             {
//                 DataItemLinkReference = "Posted Whse. Receipt Header";
//                 DataItemLink = "No." = field("No.");

//                 column(Item_No_; "Item No.") { }
//                 column(Description; Description) { }
//                 column(Bin_Code; "Bin Code") { }
//                 column(Quantity; Quantity) { }
//                 column(Unit_of_Measure_Code; "Unit of Measure Code") { }
//             }
//         }
//     }
//     var
//         Locations: Record Location;
//         LocationName: Text[200];
//         LocationAddress: Text[200];
//         From: Text[200];
//         PO: Record "Purchase Header";
//         TS: Record "Transfer Shipment Header";
//         PWRL: Record "Posted Whse. Receipt Line";

//     trigger OnPreReport()
//     begin
//         if Locations.Get("Posted Whse. Receipt Header"."Location Code") then begin
//             LocationName := Locations.Name;
//             LocationAddress := Locations.Address;
//         end;
//         PWRL.Reset();
//         PWRL.SetRange("No.", "Posted Whse. Receipt Header"."No.");
//         if PWRL.FindFirst() then begin
//             if PWRL."Source Document" = Enum::"Warehouse Activity Source Document"::"Inbound Transfer" then begin
//                 if TS.Get(PWRL."Source No.") then From := TS."Transfer-from Name";
//             end;
//             if PWRL."Source Document" = Enum::"Warehouse Activity Source Document"::"Purchase Order" then begin
//                 if PO.Get(PWRL."Source No.") then From := PO."Buy-from Vendor Name";
//             end;
//         end;
//     end;
// }