// page 50217 "User Access List"
// {
//     Caption = 'User Access List';
//     PageType = List;
//     UsageCategory = Lists;
//     ApplicationArea = All;
//     SourceTable = "User Access List";

//     layout
//     {
//         area(Content)
//         {
//             repeater(Group)
//             {
//                 field("User Name"; Rec."User Name")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Role Id"; Rec."Role Id")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Object Type"; Rec."Object Type")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Object Id"; Rec."Object Id")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Object Name"; Rec."Object Name")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Insert Permission"; Rec."Insert Permission")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Read Permission"; Rec."Read Permission")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Modify Permission"; Rec."Modify Permission")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Delete Permission"; Rec."Delete Permission")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Execute Permission"; Rec."Execute Permission")
//                 {
//                     ApplicationArea = All;
//                 }
//             }
//         }
//     }
//     trigger OnOpenPage()
//     var
//         UserAccessControl: Record "Access Control";
//         MetaDataPermission: Record "Metadata Permission";
//         PK: Integer;
//     begin
//         Rec.DeleteAll();
//         UserAccessControl.Reset();
//         if UserAccessControl.FindSet() then begin
//             repeat
//                 rec.Init();
//                 rec."User Security ID" := UserAccessControl."User Security ID";
//                 rec."Role Id" := UserAccessControl."Role ID";
//                 rec."Company Name" := UserAccessControl."Company Name";
//                 MetaDataPermission.Reset();
//                 MetaDataPermission.SetRange("Role ID", rec."Role Id");
//                 if MetaDataPermission.FindSet() then begin
//                     repeat
//                         rec."Object Type" := MetaDataPermission."Object Type";
//                         rec."Object Id" := MetaDataPermission."Object ID";
//                         rec."Insert Permission" := MetaDataPermission."Insert Permission";
//                         rec."Read Permission" := MetaDataPermission."Read Permission";
//                         rec."Modify Permission" := MetaDataPermission."Modify Permission";
//                         rec."Delete Permission" := MetaDataPermission."Delete Permission";
//                         rec."Execute Permission" := MetaDataPermission."Execute Permission";
//                         PK += 1;
//                         rec.PK := PK;
//                         rec.Insert();
//                     until MetaDataPermission.Next() = 0;
//                 end;
//             until UserAccessControl.Next() = 0;
//         end;
//     end;
// }