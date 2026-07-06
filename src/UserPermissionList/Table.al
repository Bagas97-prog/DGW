// table 50211 "User Access List"
// {
//     DataClassification = ToBeClassified;

//     fields
//     {
//         field(1; "PK"; Integer)
//         {
//             Caption = 'PK';
//             DataClassification = ToBeClassified;
//         }
//         field(2; "User Security ID"; GUID)
//         {
//             Caption = 'PK';
//             DataClassification = ToBeClassified;
//         }
//         field(3; "User Name"; Code[50])
//         {
//             Caption = 'User Name';
//             FieldClass = FlowField;
//             CalcFormula = lookup(User."User Name" where("User Security ID" = field("User Security ID")));
//         }
//         field(4; "Role Id"; Code[20])
//         {
//             Caption = 'Role Id';
//             DataClassification = ToBeClassified;
//         }
//         field(5; "Company Name"; Text[30])
//         {
//             Caption = 'Company Name';
//             DataClassification = ToBeClassified;
//         }
//         field(6; "Object Type"; Option)
//         {
//             Caption = 'Object Type';
//             DataClassification = ToBeClassified;
//             OptionMembers = "Table Data","Table",,"Report",,"Codeunit","XMLport","MenuSuite","Page","Query","System",,,,,,,,,;
//             OptionCaption = 'Table Data,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System,,,,,,,,,';
//         }
//         field(7; "Object Id"; Integer)
//         {
//             Caption = 'Object Id';
//             DataClassification = ToBeClassified;
//         }
//         field(8; "Object Name"; Text[250])
//         {
//             CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = FIELD("Object Type"),
//                                                                            "Object ID" = FIELD("Object ID")));
//             Caption = 'Object Name';
//             FieldClass = FlowField;
//         }
//         field(9; "Insert Permission"; Option)
//         {
//             Caption = 'Insert Permission';
//             DataClassification = ToBeClassified;
//             InitValue = Yes;
//             OptionCaption = ' ,Yes,Indirect';
//             OptionMembers = " ",Yes,Indirect;
//         }

//         field(10; "Read Permission"; Option)
//         {
//             Caption = 'Read Permission';
//             DataClassification = ToBeClassified;
//             InitValue = Yes;
//             OptionCaption = ' ,Yes,Indirect';
//             OptionMembers = " ",Yes,Indirect;
//         }
//         field(11; "Modify Permission"; Option)
//         {
//             Caption = 'Modify Permission';
//             DataClassification = ToBeClassified;
//             InitValue = Yes;
//             OptionCaption = ' ,Yes,Indirect';
//             OptionMembers = " ",Yes,Indirect;
//         }
//         field(12; "Delete Permission"; Option)
//         {
//             Caption = 'Delete Permission';
//             DataClassification = ToBeClassified;
//             InitValue = Yes;
//             OptionCaption = ' ,Yes,Indirect';
//             OptionMembers = " ",Yes,Indirect;
//         }
//         field(13; "Execute Permission"; Option)
//         {
//             Caption = 'Execute Permission';
//             DataClassification = ToBeClassified;
//             InitValue = Yes;
//             OptionCaption = ' ,Yes,Indirect';
//             OptionMembers = " ",Yes,Indirect;
//         }
//     }

//     keys
//     {
//         key(PK; "PK")
//         {
//             Clustered = true;
//         }
//     }

// }