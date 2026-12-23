// page 50279 "Approval IT"
// {
//     Caption = 'Approval IT';
//     PageType = List;
//     UsageCategory = Lists;
//     ApplicationArea = All;
//     SourceTable = "Approval IT";
//     InsertAllowed = false;
//     DeleteAllowed = false;
//     Editable = true;
//     Permissions = tabledata "Warehouse Shipment Header" = RIMD;
//     layout
//     {
//         area(Content)
//         {
//             repeater(Group)
//             {
//                 field("Approval Entry"; Rec."Approval Entry")
//                 {
//                     Caption = 'Approval Entry';
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field("Document No."; Rec."Document No.")
//                 {
//                     Caption = 'WS No.';
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field(Requester; Rec.Requester)
//                 {
//                     Caption = 'Requester';
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field("Request Time"; Rec."Request Time")
//                 {
//                     Caption = 'Request Time';
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field(Approver; Rec.Approver)
//                 {
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field("Action Time"; Rec."Action Time")
//                 {
//                     Caption = 'Action Time';
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field(Action; Rec.Action)
//                 {
//                     Caption = 'Action';
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field(Notes; Rec.Notes)
//                 {
//                     Caption = 'Notes';
//                     ApplicationArea = All;
//                     editable = false;
//                 }
//                 field("Reject Notes"; Rec."Reject Notes")
//                 {
//                     Caption = 'Reject Notes';
//                     ApplicationArea = All;
//                     editable = Rec.Action = Rec.Action::Open;
//                 }
//             }
//         }
//     }
//     actions
//     {
//         area(processing)
//         {
//             action("Show Notes")
//             {
//                 Caption = 'Show Notes';
//                 image = Notes;
//                 ApplicationArea = All;
//                 trigger OnAction()
//                 begin
//                     Message(Rec.Notes);
//                 end;
//             }
//             action("Approve")
//             {
//                 Caption = 'Approve';
//                 image = Approve;
//                 ApplicationArea = All;
//                 trigger OnAction()
//                 var
//                     WSHead: Record "Warehouse Shipment Header";
//                 begin
//                     if Rec.Approver <> USERID then
//                         Error('Anda bukan approver untuk dokumen ini, mohon hubungi approver yang bersangkutan.');
//                     WSHead.Get(Rec."Document No.");
//                     WSHead."Approval Status" := WSHead."Approval Status"::Approved;
//                     WSHead.Modify();
//                     Rec.Action := Rec.Action::Approved;
//                     Rec."Action Time" := CurrentDateTime;
//                     Rec.Modify(true);
//                     CurrPage.Update(false);
//                     Message('Warehouse Shipment berhasil di-approve.');
//                 end;
//             }
//             action("Reject")
//             {
//                 Caption = 'Reject';
//                 Image = Reject;
//                 ApplicationArea = All;

//                 trigger OnAction()
//                 var
//                     WSHead: Record "Warehouse Shipment Header";
//                 begin
//                     if Rec."Reject Notes" = '' then begin
//                         if not Confirm('Reject Notes belum diisi. Apakah Anda yakin ingin melanjutkan?', false) then
//                             exit;
//                     end else begin
//                         if not Confirm('Apakah Anda yakin ingin melakukan Reject?', false) then
//                             exit;
//                     end;
//                     if not WSHead.Get(Rec."Document No.") then
//                         Error('Warehouse Shipment tidak ditemukan.');
//                     WSHead.Validate("Approval Status", WSHead."Approval Status"::Rejected);
//                     WSHead.Validate("Reject Notes", Rec."Reject Notes");
//                     WSHead.Modify(true);
//                     Rec.Action := Rec.Action::Rejected;
//                     Rec."Action Time" := CurrentDateTime;
//                     Rec.Modify(true);
//                     CurrPage.Update(false);
//                     Message('Warehouse Shipment berhasil di-reject.');
//                 end;
//             }
//         }
//         area(Promoted)
//         {
//             actionref("ShowNotes_Promoted"; "Show Notes") { }
//             actionref("Approve_Promoted"; "Approve") { }
//             actionref("Reject_Promoted"; "Reject") { }
//         }
//     }
//     trigger OnOpenPage()
//     begin
//         Rec.FilterGroup(2);
//         Rec.SetRange(Approver, UserId());
//         Rec.FilterGroup(0);
//     end;
// }