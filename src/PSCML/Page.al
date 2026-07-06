page 50204 PSCML
{
    Caption = 'PSCML';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = PSCML;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                }
                field("Cost Amount Actual (LCY)"; Rec."Cost Amount Actual (LCY)")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Parent Customer Name"; Rec."Parent Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field("Transaction Specification"; Rec."Transaction Specification")
                {
                    ApplicationArea = All;
                }
                field("Return Order No."; Rec."Return Order No.")
                {
                    ApplicationArea = All;
                }
                field("Return Receipt No."; Rec."Return Receipt No.")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Bill-to Customer Name"; Rec."Bill-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Parent Customer Code"; Rec."Parent Customer Code")
                {
                    ApplicationArea = All;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                }
                field("Region Name"; Rec."Region Name")
                {
                    ApplicationArea = All;
                }
                field("Area"; Rec."Area")
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    trigger OnOpenPage()
    var
        PSCML: Record "Sales Cr.Memo Line";
        MyPSCM: Record PSCML;
        Dimension: Record "Dimension Set Entry";
        DimVal: Record "Dimension Value";
        PK: Integer;
        Areas: Record "Area";
    begin
        MyPSCM.DeleteAll();
        PK := 0;
        PSCML.Reset();
        PSCML.SetFilter(Type, '<>''''');
        if PSCML.FindSet() then begin
            repeat
                MyPSCM.Init();
                PK += 1;
                MyPSCM."Entry No." := PK;
                MyPSCM."Posting Date" := PSCML."Posting Date";
                MyPSCM.Description := PSCML.Description;
                MyPSCM.Quantity := PSCML.Quantity;
                MyPSCM."Unit Price" := PSCML."Unit Price";
                MyPSCM."Line Amount" := PSCML."Line Amount";
                MyPSCM."Global Dimension 1 Code" := PSCML."Shortcut Dimension 1 Code";
                MyPSCM."Global Dimension 2 Code" := PSCML."Shortcut Dimension 2 Code";
                MyPSCM."Location Code" := PSCML."Location Code";
                MyPSCM."Document No." := PSCML."Document No.";
                MyPSCM."Gen. Bus. Posting Group" := PSCML."Gen. Bus. Posting Group";
                MyPSCM."Gen. Prod. Posting Group" := PSCML."Gen. Prod. Posting Group";
                MyPSCM."Transaction Type" := PSCML."Transaction Type";
                MyPSCM."Transaction Specification" := PSCML."Transaction Specification";
                MyPSCM."Return Order No." := PSCML."Order No.";
                MyPSCM."Return Receipt No." := PSCML."Return Receipt No.";
                MyPSCM."Sell-to Customer No." := PSCML."Sell-to Customer No.";
                MyPSCM."Bill-to Customer No." := PSCML."Bill-to Customer No.";
                MyPSCM."Line No." := PSCML."Line No.";
                MyPSCM.Type := PSCML.Type;
                MyPSCM."Item No." := PSCML."No.";
                MyPSCM."Unit of Measure Code" := PSCML."Unit of Measure Code";
                MyPSCM."VAT Prod. Posting Group" := PSCML."VAT Prod. Posting Group";
                MyPSCM."Line Discount Amount" := PSCML."Line Discount Amount";
                MyPSCM.Amount := PSCML.Amount;
                MyPSCM."Amount Including VAT" := PSCML."Amount Including VAT";
                Areas.Reset();
                Areas.SetRange(Code, PSCML."Area");
                if Areas.FindFirst() then
                    MyPSCM."Area" := Areas.Text
                else
                    MyPSCM."Area" := '';
                // SOURCE DIMENSION
                Dimension.Reset();
                Dimension.SetRange("Dimension Set ID", PSCML."Dimension Set ID");
                Dimension.SetFilter("Dimension Code", 'REGION');
                if Dimension.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", Dimension."Dimension Code");
                    DimVal.SetRange(Code, Dimension."Dimension Value Code");
                    if DimVal.FindFirst() then MyPSCM."Region Name" := DimVal.Name;
                end;
                // SOURCE DIMENSION
                MyPSCM.Insert();
            until PSCML.Next() = 0;
        end;
    end;
}