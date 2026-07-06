// pageextension 50206 "Warehouse Shipment Line" extends "Whse. Shipment Subform"
// {
//     layout
//     {
//         addafter("Qty. Outstanding")
//         {
//             field("QTY BOX/JAR/DRUM"; Rec."QTY BOX/JAR/DRUM")
//             {
//                 ApplicationArea = All;
//                 trigger OnValidate()
//                 begin
//                     CheckShipTotal();
//                 end;
//             }
//             field("UOM BOX/JAR/DRUM"; Rec."UOM BOX/JAR/DRUM")
//             {
//                 ApplicationArea = All;
//                 trigger OnValidate()
//                 begin
//                     CheckShipTotal();
//                 end;
//             }
//             field("QTY PCS"; Rec."QTY PCS")
//             {
//                 ApplicationArea = All;
//                 trigger OnValidate()
//                 begin
//                     CheckShipTotal();
//                 end;
//             }
//         }
//     }
//     procedure CheckShipTotal()
//     var
//         IUOM: Record "Item Unit of Measure";
//         Total: Decimal;
//         Q1: Decimal;
//         Q2: Decimal;
//     begin
//         Total := 0;
//         IUOM.Reset();
//         IUOM.SetRange("Item No.", Rec."Item No.");
//         if rec."QTY PCS" > 0 then begin
//             IUOM.SetRange(Code, 'PCS');
//             if IUOM.FindFirst() then
//                 Total := Total + (IUOM."Qty. per Unit of Measure" * Rec."QTY PCS")
//             else
//                 Error('There is no PCS UOM on this item!');
//         end;
//         if rec."QTY BOX/JAR/DRUM" > 0 then begin
//             if rec."UOM BOX/JAR/DRUM" = '' then Error('UOM BOX/JAR/DRUM cant emp ty!');
//             IUOM.Reset();
//             IUOM.SetRange("Item No.", Rec."Item No.");
//             IUOM.SetRange(Code, Rec."UOM BOX/JAR/DRUM");
//             if IUOM.FindFirst() then begin
//                 Total := Total + (IUOM."Qty. per Unit of Measure" * Rec."QTY BOX/JAR/DRUM");
//             end;
//         end;
//         rec."Qty. to Ship" := Total;
//         rec."Qty. to Ship (Base)" := Total;
//         if rec."Qty. Outstanding (Base)" < Total then Error('Calculate Shipment more then available quantity to ship, Current ' + Format(Total) + ' Available to ship ' + Format(rec."Qty. Outstanding (Base)"));
//     end;
// }