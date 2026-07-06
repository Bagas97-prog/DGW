page 50203 PSIL
{
    Caption = 'PSIL';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = PSIL;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Invoice Posting Date"; Rec."Invoice Posting Date")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field("Cost Amount Actual (LCY)"; Rec."Cost Amount Actual (LCY)")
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
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                }
                field("Line Amount Inc. Discount"; Rec."Line Amount Inc. Discount")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Region Name"; Rec."Region Name")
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
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Itemgroup Code"; Rec."Itemgroup Code")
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
                field("SO Date"; Rec."SO Date")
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
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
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
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                }
                field(GetApproveTime2; GetApproveTime())
                {
                    Caption = 'SO Approved Date';
                    ApplicationArea = All;
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                }
                field("Shipment Posting Date"; Rec."Shipment Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer Address"; Rec."Sell-to Customer Address")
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
                field("Bill-to Customer Address"; Rec."Bill-to Customer Address")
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
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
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
        PSIL: Record "Sales Invoice Line";
        MyPSIL: Record PSIL;
        Dimension: Record "Dimension Set Entry";
        DimVal: Record "Dimension Value";
        PK: Integer;
    begin
        MyPSIL.DeleteAll();
        PK := 0;
        PSIL.Reset();
        PSIL.SetFilter(Type, '<>''''');
        if PSIL.FindSet() then begin
            repeat
                MyPSIL.Init();
                PK += 1;
                MyPSIL."Entry No." := PK;
                MyPSIL."Invoice Posting Date" := PSIL."Posting Date";
                MyPSIL.Description := PSIL.Description;
                MyPSIL.Quantity := PSIL.Quantity;
                MyPSIL."Unit of Measure Code" := PSIL."Unit of Measure Code";
                MyPSIL."Unit Price" := PSIL."Unit Price";
                MyPSIL."Document No." := PSIL."Document No.";
                MyPSIL."Item No." := PSIL."No.";
                MyPSIL."Line No." := PSIL."Line No.";
                MyPSIL."Line Discount Amount" := PSIL."Line Discount Amount";
                MyPSIL.Amount := PSIL.Amount;
                MyPSIL."Amount Including VAT" := PSIL."Amount Including VAT";
                MyPSIL."Line Amount" := PSIL."Line Amount";
                MyPSIL."Global Dimension 1 Code" := PSIL."Shortcut Dimension 1 Code";
                MyPSIL."Global Dimension 2 Code" := PSIL."Shortcut Dimension 2 Code";
                MyPSIL."Location Code" := PSIL."Location Code";
                MyPSIL."Gen. Bus. Posting Group" := PSIL."Gen. Bus. Posting Group";
                MyPSIL."Gen. Prod. Posting Group" := PSIL."Gen. Prod. Posting Group";
                MyPSIL."Transaction Type" := PSIL."Transaction Type";
                MyPSIL."Transaction Specification" := PSIL."Transaction Specification";
                MyPSIL."Order No." := PSIL."Order No.";
                MyPSIL."Shipment No." := PSIL."Shipment No.";
                MyPSIL."Shipment Posting Date" := PSIL."Shipment Date";
                MyPSIL."Sell-to Customer No." := PSIL."Sell-to Customer No.";
                MyPSIL."Bill-to Customer No." := PSIL."Bill-to Customer No.";
                MyPSIL.Type := PSIL.Type;
                MyPSIL."VAT Prod. Posting Group" := PSIL."VAT Prod. Posting Group";
                // SOURCE DIMENSION
                Dimension.Reset();
                Dimension.SetRange("Dimension Set ID", PSIL."Dimension Set ID");
                Dimension.SetFilter("Dimension Code", 'REGION');
                if Dimension.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", Dimension."Dimension Code");
                    DimVal.SetRange(Code, Dimension."Dimension Value Code");
                    if DimVal.FindFirst() then MyPSIL."Region Name" := DimVal.Name;
                end;
                Dimension.Reset();
                Dimension.SetRange("Dimension Set ID", PSIL."Dimension Set ID");
                Dimension.SetFilter("Dimension Code", 'ITEMGROUP');
                if Dimension.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", Dimension."Dimension Code");
                    DimVal.SetRange(Code, Dimension."Dimension Value Code");
                    if DimVal.FindFirst() then MyPSIL."ItemGroup Code" := DimVal.Name;
                end;
                // SOURCE DIMENSION
                MyPSIL.Insert();
            until PSIL.Next() = 0;
        end;
    end;

    local procedure GetApproveTime(): Date
    var
        ApproveEntry: Record "Approval Entry";
    begin
        ApproveEntry.Reset();
        ApproveEntry.SetRange("Document No.", Rec."Order No.");
        ApproveEntry.SetRange(Status, Enum::"Approval Status"::Approved);
        if ApproveEntry.FindLast() then
            exit(DT2Date(ApproveEntry."Last Date-Time Modified"));
        exit(0D);
    end;

}