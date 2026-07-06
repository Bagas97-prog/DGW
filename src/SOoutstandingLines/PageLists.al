page 50202 "SO Outstanding Lines"
{
    Caption = 'SO Outstanding Lines IT';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    // Filter yang belum ke kirim aja/ belum close
    SourceTable = "SO Outstanding Lines";
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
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
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                }
                field("External Doc No."; Rec."External Doc No.")
                {
                    ApplicationArea = All;
                }
                field("Entry No."; Rec."Entry No.")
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
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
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
                field("Outstanding Amount (LCY)"; Rec."Outstanding Amount (LCY)")
                {
                    ApplicationArea = All;
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                }
                field("Quantity Invoiced"; Rec."Quantity Invoiced")
                {
                    ApplicationArea = All;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Parent Customer Name"; Rec."Parent Customer Name")
                {
                    ApplicationArea = All;
                }

                field("Region Name"; Rec."Region Name")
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
                field("Global Dimension Code 2"; Rec."Global Dimension Code 2")
                {
                    ApplicationArea = All;
                }
                field("ItemGroup Code"; Rec."ItemGroup Code")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Planned Delivery Date"; Rec."Planned Delivery Date")
                {
                    ApplicationArea = All;
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                }
                field("Area"; Rec."Area")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        MySOL: Record "SO Outstanding Lines";
        SoLine: Record "Sales Line";
        Dimension: Record "Dimension Set Entry";
        DimVal: Record "Dimension Value";
        PK: Integer;
        Cust: Record Customer;
    begin
        MySOL.DeleteAll();
        SoLine.Reset();
        // SoLine.SetFilter("Outstanding Quantity", '>0');
        SoLine.SetRange("Document Type", Enum::"Sales Document Type"::Order);
        if SoLine.FindSet() then begin
            repeat
                MySOL.Init();
                PK += 1;
                MySOL."Entry No." := PK;
                // SOURCE DARI SALES LINE
                MySOL."Document Type" := SoLine."Document Type";
                MySOL.Description := SoLine.Description;
                MySOL."Outstanding Quantity" := SoLine."Outstanding Quantity";
                MySOL."Unit Price" := SoLine."Unit Price";
                MySOL."Global Dimension 1 Code" := SoLine."Shortcut Dimension 1 Code";
                MySOL."Location Code" := SoLine."Location Code";
                MySOL."Document No." := SoLine."Document No.";
                MySOL."Sell-to Customer No." := SoLine."Sell-to Customer No.";
                MySOL."Bill-to Customer No." := SoLine."Bill-to Customer No.";
                MySOL."Line No." := SoLine."Line No.";
                MySOL.Type := SoLine.Type;
                MySOL."Item No." := SoLine."No.";
                MySOL.Quantity := SoLine.Quantity;
                MySOL."Unit of Measure Code" := SoLine."Unit of Measure Code";
                MySOL."Line Discount Amount" := SoLine."Line Discount Amount";
                MySOL.Amount := SoLine.Amount;
                MySOL."Amount Including VAT" := SoLine."Amount Including VAT";
                MySOL."Line Amount" := SoLine."Line Amount";
                MySOL."VAT Prod. Posting Group" := SoLine."VAT Prod. Posting Group";
                MySOL."Gen. Bus. Posting Group" := SoLine."Gen. Bus. Posting Group";
                MySOL."Gen. Prod. Posting Group" := SoLine."Gen. Prod. Posting Group";
                MySOL."Global Dimension Code 2" := SoLine."Shortcut Dimension 2 Code";
                MySOL."Planned Delivery Date" := SoLine."Planned Delivery Date";
                // SOURCE DARI SALES LINE
                // SOURCE RUMUS
                MySOL."Outstanding Amount" := SoLine."Outstanding Quantity" * SoLine."Unit Price";
                MySOL."Outstanding Amount (LCY)" := SoLine."Outstanding Quantity" * SoLine."Unit Price";
                // SOURCE RUMUS
                // SOURCE DIMENSION
                Dimension.Reset();
                Dimension.SetRange("Dimension Set ID", SoLine."Dimension Set ID");
                Dimension.SetFilter("Dimension Code", 'REGION');
                if Dimension.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", Dimension."Dimension Code");
                    DimVal.SetRange(Code, Dimension."Dimension Value Code");
                    if DimVal.FindFirst() then MySOL."Region Name" := DimVal.Name;
                end;
                Dimension.Reset();
                Dimension.SetRange("Dimension Set ID", SoLine."Dimension Set ID");
                Dimension.SetFilter("Dimension Code", 'ITEMGROUP');
                if Dimension.FindFirst() then begin
                    DimVal.Reset();
                    DimVal.SetRange("Dimension Code", Dimension."Dimension Code");
                    DimVal.SetRange(Code, Dimension."Dimension Value Code");
                    if DimVal.FindFirst() then MySOL."ItemGroup Code" := DimVal.Name;
                end;
                // SOURCE DIMENSION
                // SOURCE Csutomer
                // so SO-DGW/23-12/0228 customer parent C-000439 'PEKANBARU (RIAU)'
                Cust.Reset();
                cust.SetRange("No.", SoLine."Sell-to Customer No.");
                if Cust.FindFirst() then MySOL."Parent Customer Name" := Cust."Parent Cust Name";
                MySOL.Insert();
            until SoLine.Next() = 0;
        end;

    end;
}