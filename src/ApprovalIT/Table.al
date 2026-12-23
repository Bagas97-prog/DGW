// table 50213 "Approval IT"
// {
//     DataClassification = ToBeClassified;

//     fields
//     {
//         field(1; "Approval Entry"; Integer)
//         {
//             Caption = 'Approval Entry';
//             DataClassification = ToBeClassified;
//             AutoIncrement = true;
//         }
//         field(2; "Document No."; Code[50])
//         {
//             Caption = 'Document No.';
//             DataClassification = ToBeClassified;
//         }
//         field(3; "Requester"; Code[100])
//         {
//             Caption = 'Requester';
//             DataClassification = ToBeClassified;
//         }
//         field(4; "Request Time"; Datetime)
//         {
//             Caption = 'Request Time';
//             DataClassification = ToBeClassified;
//         }
//         field(5; "Action"; option)
//         {
//             Caption = 'Action';
//             DataClassification = ToBeClassified;
//             optionmembers = Open,Approved,Rejected,Canceled;
//         }
//         field(6; "Action Time"; Datetime)
//         {
//             Caption = 'Action Time';
//             DataClassification = ToBeClassified;
//         }

//         field(7; "Notes"; Text[1000])
//         {
//             Caption = 'Notes';
//             DataClassification = ToBeClassified;
//         }
//         field(8; "Reject Notes"; Text[1000])
//         {
//             Caption = 'Reject Notes';
//             DataClassification = ToBeClassified;
//         }
//         field(9; "Approver"; code[100])
//         {
//             Caption = 'Approver';
//             DataClassification = ToBeClassified;
//         }
//     }

//     keys
//     {
//         key(PK; "Approval Entry")
//         {
//             Clustered = true;
//         }
//     }

// }