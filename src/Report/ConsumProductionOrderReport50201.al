report 50201 "ConsumProductionOrderReport"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/ConsumptionProductionOrderReport.rdl';
    ApplicationArea = Basic, Suite;
    Caption = 'Consumption Production Order Report';
    EnableHyperlinks = true;
    UsageCategory = ReportsAndAnalysis;
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem("Value Entry"; "Value Entry")
        {
            DataItemTableView = sorting("Document No.") order(ascending) where("Item Ledger Entry Type" = const(Consumption), "Source Code" = filter('CONSUMPJNL'));
            column(PostingDate; "Posting Date") { }
            column("DocumentNo"; "Document No.") { }
            column(LotNo; LotNo) { }
            column("ItemConsumpt"; "Item No.") { }
            column(ItemOutput; ItemOutput) { }
            column(ItemLedgerEntryQuantity; "Item Ledger Entry Quantity") { }
            column(CostperUnit; "Cost per Unit") { }
            column(CostAmountActual; "Cost Amount (Actual)") { }

            trigger OnAfterGetRecord()
            begin
                ItemOutput := '';
                LotNo := '';
                ILE.Reset();
                ILE.SetRange("Document No.", "Document No.");
                ILE.SetRange("Entry Type", ILE."Entry Type"::Output);
                if ILE.FindFirst() then begin
                    ItemOutput := ILE."Item No.";
                end;
                ILE.Reset();
                ILE.Get("Item Ledger Entry No.");
                LotNo := ILE."Lot No.";
            end;
        }
    }
    var
        ItemOutput: code[50];
        LotNo: code[50];
        ILE: Record "Item Ledger Entry";
}