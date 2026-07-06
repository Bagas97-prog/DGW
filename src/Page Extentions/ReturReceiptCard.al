// pageextension 50201 "Sales Retur Receipt" extends "Sales Return Order"
// {
//     layout
//     {
//         addafter("External Document No.")
//         {
//             field("Gen. Bus. Posting Group IT"; Rec."Gen. Bus. Posting Group")
//             {
//                 Caption = 'Gen. Bus. Posting Group';
//                 ApplicationArea = All;
//             }
//         }
//     }
// }