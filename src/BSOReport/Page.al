page 50277 "BSO Report"
{
    Caption = 'BSO Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Sales Line";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTableView = WHERE("Document Type" = CONST("Blanket Order"), Type = const(Item));

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(CustomerName; CustomerName)
                {
                    Caption = 'Customer Name';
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
                field(OutstandingQuantity; OutstandingQuantityBSO)
                {
                    Caption = 'Outstanding Quantity';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                    ApplicationArea = All;
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field(OutstandingAmount; OutstandingAmount)
                {
                    Caption = 'Outstanding Amount';
                    ApplicationArea = All;
                }
                field(QuantitySO; QuantitySO)
                {
                    caption = 'Quantity SO';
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
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Global Dimension 1 Code';
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Global Dimension 2 Code';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = All;
                }
                field(ExternalDocNo; ExternalDocNo)
                {
                    Caption = 'External Document No.';
                    ApplicationArea = All;
                }
                field(OrderDate; OrderDate)
                {
                    Caption = 'Order Date';
                    ApplicationArea = All;
                }
                field(ItemGroupCode; ItemGroupCode)
                {
                    Caption = 'Item Group';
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
                field(ParentCustomerName; ParentCustomerName)
                {
                    Caption = 'Parent Customer Name';
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        CustomerName: Text[200];
        QuantitySO: Decimal;
        // AmountBSO: Decimal;
        OutstandingQuantityBSO: Decimal;
        OutstandingAmount: Decimal;
        ItemGroupCode: Code[20];
        ParentCustomerName: Text[200];
        ExternalDocNo: Code[35];
        OrderDate: Date;
        BSOHeader: Record "Sales Header";
        // BSOLine: Record "Sales Line";
        SOLine: Record "Sales Line";
        SOHeader: Record "Sales Header";
        Customer: Record Customer;
        DefDim: Record "Default Dimension";

    local procedure GathereData()
    begin
        ResetVariables();
        if SOHeader.Get(Rec."Document Type", Rec."Document No.") then begin
            CustomerName := SOHeader."Sell-to Customer Name";
        end;
        // if BSOLine.Get(Enum::"Sales Document Type"::"Blanket Order", Rec."Blanket Order No.", Rec."Blanket Order Line No.") then begin
        if BSOHeader.Get(Enum::"Sales Document Type"::"Blanket Order", Rec."Document No.") then begin
            ExternalDocNo := BSOHeader."External Document No.";
            OrderDate := BSOHeader."Order Date";
        end;
        // QuantityBSO := BSOLine.Quantity;
        // AmountBSO := BSOLine.Amount;
        OutstandingAmount := Rec.Amount;
        SOLine.SetRange("Document Type", Enum::"Sales Document Type"::Order);
        SOLine.SetRange("Blanket Order No.", Rec."Document No.");
        SOLine.SetRange("Blanket Order Line No.", Rec."Line No.");
        if SOLine.FindSet() then begin
            repeat
                SOLine.CalcSums(Quantity);
                QuantitySO := SOLine.Quantity;
                OutstandingQuantityBSO := Rec.Quantity - SOLine.Quantity;
                SOLine.CalcSums(Amount);
                OutstandingAmount := Rec.Amount - SOLine.Amount;
            until SOLine.Next() = 0;
        end;
        if DefDim.Get(27, Rec."No.", 'ITEMGROUP') then ItemGroupCode := DefDim."Dimension Value Code";
        if Customer.Get(Rec."Sell-to Customer No.") then ParentCustomerName := Customer."Parent Cust Name";
        // end;
    end;

    local procedure ResetVariables()
    begin

        CustomerName := '';
        QuantitySO := 0;
        // AmountBSO := 0;
        OutstandingQuantityBSO := Rec.Quantity;
        OutstandingAmount := 0;
        ItemGroupCode := '';
        ParentCustomerName := '';
        ExternalDocNo := '';
        OrderDate := 0D;
        BSOHeader.Reset();
        // BSOLine.Reset();
        SOHeader.Reset();
        SOLine.Reset();
        Customer.Reset();
        DefDim.Reset();
    end;

    trigger OnAfterGetRecord()
    begin
        GathereData();
    end;
}