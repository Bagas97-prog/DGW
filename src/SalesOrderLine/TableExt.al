tableextension 50214 "Sales Line Ext" extends "Sales Line"
{
    fields
    {
        // modify("No.")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         DefDim: Record "Default Dimension";
        //         SOHead: Record "Sales Header";
        //     begin
        //         DefDim.Reset();
        //         DefDim.SetRange("Table ID", Database::Item);
        //         DefDim.SetRange("No.", Rec."No.");
        //         DefDim.SetRange("Dimension Code", 'ITEMGROUP');

        //         if DefDim.FindFirst() then
        //             Rec."Item Group" := DefDim."Dimension Value Code";

        //         DefDim.Reset();
        //         DefDim.SetRange("Table ID", Database::Item);
        //         DefDim.SetRange("No.", Rec."No.");
        //         DefDim.SetRange("Dimension Code", 'PRODUCT');

        //         if DefDim.FindFirst() then
        //             Rec."Product Group" := DefDim."Dimension Value Code";

        //         DefDim.Reset();
        //         DefDim.SetRange("Table ID", Database::Item);
        //         DefDim.SetRange("No.", Rec."No.");
        //         DefDim.SetRange("Dimension Code", 'BAHANAKTIF');

        //         if DefDim.FindFirst() then
        //             Rec."Bahan Aktif" := DefDim."Dimension Value Code";

        //         if SOHead.Get(Rec."Document Type", Rec."Document No.") then
        //             if SOHead."Currency Code" = 'USD' then
        //                 Rec.Validate("VAT Prod. Posting Group", 'NOVAT');
        //     end;
        // }
        field(50214; "Quantity SO"; Decimal)
        {
            Caption = 'Quantity SO';
            FieldClass = FlowField;
            // CalcFormula = Sum("Sales Line".Quantity where("Blanket Order No." = field("Document No."), "Blanket Order Line No." = field("Line No."), "Document Type" = const(Order)));
            CalcFormula = sum("Sales Line".Quantity where("Blanket Order No." = field("Document No."), "Blanket Order Line No." = field("Line No."), "Document Type" = const(Order)));
        }
        field(50215; "Selected BSO No."; Code[50])
        {
            Caption = 'Selected BSO No.';
            DataClassification = ToBeClassified;
        }
        field(50216; "Selected BSO Line No."; Integer)
        {
            Caption = 'Selected BSO Line No.';
            DataClassification = ToBeClassified;
        }
        field(50217; "Matpro Request No"; Code[30])
        {
            Caption = 'Matpro Request No';
            DataClassification = ToBeClassified;
        }
        field(50218; "Matpro Request Line No"; Integer)
        {
            Caption = 'Matpro Request Line No';
            DataClassification = ToBeClassified;
        }
        // field(50219; "Item Group"; code[50])
        // {
        //     Caption = 'Item Group';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Dimension Value".Code where("Dimension Code" = const('ITEMGROUP'));
        // }
        // field(50220; "Product Group"; code[50])
        // {
        //     Caption = 'Product Group';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Dimension Value".Code where("Dimension Code" = const('PRODUCT'));
        // }
        // field(50221; "Bahan Aktif"; code[50])
        // {
        //     Caption = 'Bahan Aktif';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Dimension Value".Code where("Dimension Code" = const('BAHANAKTIF'));
        // }
    }

}