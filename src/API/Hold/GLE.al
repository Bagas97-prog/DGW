page 50263 "API GLE DP"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'GLE';

    EntityCaption = 'GLE';
    EntitySetCaption = 'GLE';
    EntityName = 'GLE';

    ODataKeyFields = SystemId;
    SourceTable = "G/L Entry";

    Extensible = false;
    DelayedInsert = true;
    Permissions = tabledata "Sales Invoice Line" = R;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("PostingDate"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("SourceNo"; Rec."Source No.")
                {
                    ApplicationArea = All;
                }
                field("SourceType"; Rec."Source Type")
                {
                    ApplicationArea = All;
                }
                field("SourceCode"; Rec."Source Code")
                {
                    ApplicationArea = All;
                }
                field("DocumentNo"; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("GLAccountNo"; Rec."G/L Account No.")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("GLAccountName"; Rec."G/L Account Name")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("RegionCode"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("CustomerGroupCode"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("DebitAmount"; Rec."Debit Amount")
                {
                    ApplicationArea = All;
                }
                field("CreditAmount"; Rec."Credit Amount")
                {
                    ApplicationArea = All;
                }
                field(Keterangan; Rec.Keterangan)
                {
                    ApplicationArea = All;
                }
                field(Expense; Rec.Expense)
                {
                    ApplicationArea = All;
                }

                field("GenPostingType"; Rec."Gen. Posting Type")
                {
                    ApplicationArea = All;
                }
                field(ProductClass; Rec.ProductClass)
                {
                    ApplicationArea = All;
                }

                field("UserID"; Rec."User ID")
                {
                    ApplicationArea = All;
                }
                field("GenBusPostingGroup"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("GenProdPostingGroup"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("BalAccountType"; Rec."Bal. Account Type")
                {
                    ApplicationArea = All;
                }
                field("BalAccountNo"; Rec."Bal. Account No.")
                {
                    ApplicationArea = All;
                }
                field("VATReportingDate"; Rec."VAT Reporting Date")
                {
                    ApplicationArea = All;
                }
                field("EntryNo"; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("ProductCode"; Rec."Shortcut Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("ItemGroupCode"; Rec."Shortcut Dimension 4 Code")
                {
                    ApplicationArea = All;
                }
                field("ProductClassificationCode"; Rec."Shortcut Dimension 5 Code")
                {
                    ApplicationArea = All;
                }
                field("ExpenseCode"; Rec."Shortcut Dimension 6 Code")
                {
                    ApplicationArea = All;
                }
                field("BahanAktifCode"; Rec."Shortcut Dimension 7 Code")
                {
                    ApplicationArea = All;
                }
                field("AreaCode"; Rec."Shortcut Dimension 8 Code")
                {
                    ApplicationArea = All;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field("LastModifiedDateTime"; Rec."Last Modified DateTime")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}