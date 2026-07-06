// pageextension 50215 "Purchase Order Subform Ext" extends "Purchase Order Subform"
// {
//     actions
//     {
//         addafter("Dr&op Shipment")
//         {
//             action(CancelDropship)
//             {
//                 ApplicationArea = All;

//                 trigger OnAction()
//                 begin
//                     if Rec."Drop Shipment" = true then Rec."Drop Shipment" := false else Rec."Drop Shipment" := true;
//                 end;
//             }
//         }
//     }
// }