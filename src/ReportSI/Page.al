page 50213 "Sales Invoice Report IT List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Sales Invoice Report IT";
    Caption = 'Sales Invoice Report IT List';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("PK"; rec."PK")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = All;
                }
                field("Posting Date"; rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Document Type"; rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("Document No."; rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Customer No."; rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Parent Customer Name"; Rec."Parent Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Description"; rec."Description")
                {
                    ApplicationArea = All;
                }
                field("Amount"; rec."Amount")
                {
                    ApplicationArea = All;
                }
                field("Original Amt. (LCY)"; rec."Original Amt. (LCY)")
                {
                    ApplicationArea = All;
                }
                field("Remaining Amount"; rec."Remaining Amount")
                {
                    ApplicationArea = All;
                }
                field("Remaining Amt. (LCY)"; rec."Remaining Amt. (LCY)")
                {
                    ApplicationArea = All;
                }
                field("Due Date"; rec."Due Date")
                {
                    ApplicationArea = All;
                }
                field("CustomerGroup Code"; rec."CustomerGroup Code")
                {
                    ApplicationArea = All;
                }
                field("Region Code"; rec."Region Code")
                {
                    ApplicationArea = All;
                }
                field("User ID"; rec."User ID")
                {
                    ApplicationArea = All;
                }
                field("Last Payment Date"; Rec."Last Payment Date")
                {
                    ApplicationArea = All;
                }
                field("Last Payment Number"; Rec."Last Payment Number")
                {
                    ApplicationArea = All;
                }
                field("Aging Days from (LPD)"; Rec."Aging Days from (LPD)")
                {
                    ApplicationArea = All;
                }
                field("Applied Document"; Rec."Applied Document")
                {
                    ApplicationArea = All;
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ApplicationArea = All;
                }
                field("Sales (LCY)"; Rec."Sales (LCY)")
                {
                    ApplicationArea = All;
                }
                field("Area Code"; Rec."Area Code")
                {
                    ApplicationArea = All;
                }
                field("ProductClassification Code"; Rec."ProductClassification Code")
                {
                    ApplicationArea = All;
                }
                field("Expense Code"; Rec."Expense Code")
                {
                    ApplicationArea = All;
                }
                field("Source Code"; Rec."Source Code")
                {
                    ApplicationArea = All;
                }
                field("Pmt. Discount Date"; Rec."Pmt. Discount Date")
                {
                    ApplicationArea = All;
                }
                field("Pmt. Disc. Tolerance Date"; Rec."Pmt. Disc. Tolerance Date")
                {
                    ApplicationArea = All;
                }
                field("Original Pmt. Disc. Possible"; Rec."Original Pmt. Disc. Possible")
                {
                    ApplicationArea = All;
                }
                field("Remaining Pmt. Disc. Possible"; Rec."Remaining Pmt. Disc. Possible")
                {
                    ApplicationArea = All;
                }
                field("Max. Payment Tolerance"; Rec."Max. Payment Tolerance")
                {
                    ApplicationArea = All;
                }

                field("Parent Customer Code IT"; Rec."Parent Customer Code IT")
                {
                    Caption = 'Parent Customer Code';
                    ApplicationArea = All;
                }
                field("Parent Customer Name IT"; Rec."Parent Customer Name IT")
                {
                    Caption = 'Parent Customer Name';
                    ApplicationArea = All;
                }
                field(Open; Rec.Open)
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    trigger OnOpenPage()
    var
        CLE: Record "Cust. Ledger Entry";
        DCLE: Record "Detailed Cust. Ledg. Entry";
        AppliedDoc: Text;
    begin
        Rec.DeleteAll();
        CLE.Reset();
        CLE.SetRange("Document Type", Enum::"Gen. Journal Document Type"::Invoice);
        if CLE.FindSet() then begin
            repeat
                Rec.Init();
                Rec.PK := CLE."Entry No.";
                DCLE.Reset();
                DCLE.SetRange("Cust. Ledger Entry No.", CLE."Entry No.");
                DCLE.SetFilter("Entry Type", '<>Initial Entry');
                if DCLE.FindSet() then begin
                    AppliedDoc := '';
                    repeat
                        AppliedDoc += DCLE."Document No." + ';';
                        Rec."Last Payment Date" := DCLE."Posting Date";
                        Rec."Last Payment Number" := DCLE."Document No.";
                    until DCLE.Next() = 0;
                    Rec."Applied Document" := AppliedDoc;
                    // Rec."Aging Days from (LPD)" := WorkDate() - Rec."Last Payment Date";
                    Rec.CALCFIELDS("Posting Date");
                    if Rec."Last Payment Date" <> 0D then
                        Rec."Aging Days from (LPD)" := Rec."Last Payment Date" - Rec."Posting Date"
                    else
                        rec."Aging Days from (LPD)" := 0;
                end;
                Rec.Insert();
            until CLE.Next() = 0;
        end;
    end;
}