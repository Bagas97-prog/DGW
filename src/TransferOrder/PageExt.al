pageextension 50223 "Transfer Order Ext IT" extends "Transfer Order"
{
    layout
    {
        modify("Transfer-to Code")
        {
            trigger OnAfterValidate()
            var
                Dimensi: Record "Default Dimension";
            begin
                if Rec."Transfer-to Code" <> '' then begin
                    Dimensi.Reset();
                    Dimensi.SetRange("Table ID", 14);
                    Dimensi.SetRange("No.", Rec."Transfer-to Code");
                    Dimensi.SetRange("Dimension Code", 'REGION');
                    if Dimensi.FindFirst() then
                        Rec."Shortcut Dimension 1 Code" := Dimensi."Dimension Value Code"
                    else
                        Rec."Shortcut Dimension 1 Code" := '';
                end else
                    Rec."Shortcut Dimension 1 Code" := '';
            end;
        }
    }
}