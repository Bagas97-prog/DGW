pageextension 50222 "General Ledger Entries Ext" extends "General Ledger Entries"
{
    layout
    {
        addafter("Posting Date")
        {
            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
            }
        }
        addafter("Shortcut Dimension 8 Code")
        {
            field(DimensionBU; DimensionBU)
            {
                ApplicationArea = All;
                Caption = 'Business Unit';
            }
            field(DimensionDepartment; DimensionDepartment)
            {
                ApplicationArea = All;
                Caption = 'Department';
            }
            field(DimensionDivision; DimensionDivision)
            {
                ApplicationArea = All;
                Caption = 'Division';
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        DimSetEntry: record "Dimension Set Entry";
    begin
        DimSetEntry.Reset();
        DimSetEntry.SetRange("Dimension Set ID", Rec."Dimension Set ID");
        DimSetEntry.SetRange("Dimension Code", 'BUSINESSUNIT');
        if DimSetEntry.FindFirst() then
            DimensionBU := DimSetEntry."Dimension Value Code"
        else
            DimensionBU := '';
        DimSetEntry.Reset();
        DimSetEntry.SetRange("Dimension Set ID", Rec."Dimension Set ID");
        DimSetEntry.SetRange("Dimension Code", 'DEPARTMENT');
        if DimSetEntry.FindFirst() then
            DimensionDepartment := DimSetEntry."Dimension Value Code"
        else
            DimensionDepartment := '';
        DimSetEntry.Reset();
        DimSetEntry.SetRange("Dimension Set ID", Rec."Dimension Set ID");
        DimSetEntry.SetRange("Dimension Code", 'DIVISION');
        if DimSetEntry.FindFirst() then
            DimensionDivision := DimSetEntry."Dimension Value Code"
        else
            DimensionDivision := '';
    end;

    var
        DimensionBU: code[50];
        DimensionDepartment: code[50];
        DimensionDivision: code[50];
}