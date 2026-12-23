pageextension 50239 MfdgyExtension extends "Output Journal"
{
    layout
    {
        modify("Order No.")
        {
            trigger onAfterValidate()
            var
                ILE: record "Item Ledger Entry";
            begin
                ILE.Reset();
                ILE.SetRange("Document No.", Rec."Order No.");
                ILE.SetRange("Entry Type", ILE."Entry Type"::Consumption);
                if not ILE.FindFirst() then
                    Error('Consumption entry not found for order %1', Rec."Order No.");
            end;
        }
    }
}