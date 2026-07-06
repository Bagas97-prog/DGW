codeunit 50201 "Bin Report"
{
    trigger OnRun()
    begin
        BinReport.DeleteAll();
        CopyBinAndLot();
        UpdateReport();
    end;

    procedure CopyBinAndLot()
    begin
        BinContent.Reset();
        if BinContent.FindSet() then begin
            repeat
                WarehouseEntries.Reset();
                WarehouseEntries.SetRange("Item No.", BinContent."Item No.");
                WarehouseEntries.SetRange("Location Code", BinContent."Location Code");
                WarehouseEntries.SetRange("Bin Code", BinContent."Bin Code");
                WarehouseEntries.SetRange("Unit of Measure Code", BinContent."Unit of Measure Code");
                if WarehouseEntries.FindSet() then begin
                    repeat
                        BinReport.Reset();
                        BinReport.SetRange("Item No.", BinContent."Item No.");
                        BinReport.SetRange("Location Code", BinContent."Location Code");
                        BinReport.SetRange("Bin Code", BinContent."Bin Code");
                        BinReport.SetRange("Unit of Measure Code", BinContent."Unit of Measure Code");
                        BinReport.SetRange("Lot No.", WarehouseEntries."Lot No.");
                        if BinReport.FindFirst() = false then begin
                            BinReport.Init();
                            PK := PK + 1;
                            BinReport."Entry No." := PK;
                            BinReport."Location Code" := BinContent."Location Code";
                            BinReport."Zone Code" := BinContent."Zone Code";
                            BinReport."Bin Code" := BinContent."Bin Code";
                            BinReport."Item No." := BinContent."Item No.";
                            BinReport."Bin Type Code" := BinContent."Bin Type Code";
                            BinReport."Warehouse Class Code" := BinContent."Warehouse Class Code";
                            BinReport."Block Movement" := BinContent."Block Movement";
                            BinReport."Min. Qty." := BinContent."Min. Qty.";
                            BinReport."Max. Qty." := BinContent."Max. Qty.";
                            BinReport."Bin Ranking" := BinContent."Bin Ranking";
                            BinReport.Fixed := BinContent.Fixed;
                            BinReport."Cross-Dock Bin" := BinContent."Cross-Dock Bin";
                            BinReport.Default := BinContent.Default;
                            BinReport."Variant Code" := BinContent."Variant Code";
                            BinReport."Unit of Measure Code" := BinContent."Unit of Measure Code";
                            BinReport."Qty. per Unit of Measure" := BinContent."Qty. per Unit of Measure";
                            BinReport.Dedicated := BinContent.Dedicated;
                            BinReport."Lot No." := WarehouseEntries."Lot No.";
                            BinReport.Insert()
                        end;
                    until WarehouseEntries.Next() = 0;
                end;
            until BinContent.Next() = 0;
        end;
    end;

    procedure UpdateReport()
    begin
        BinReport.Reset();
        if BinReport.FindSet() then begin
            repeat
                // Lot Date
                if BinReport."Lot No." <> '' then begin
                    ItemLedger.Reset();
                    ItemLedger.SetRange("Item No.", BinReport."Item No.");
                    ItemLedger.SetRange("Lot No.", BinReport."Lot No.");
                    if ItemLedger.FindFirst() then begin
                        BinReport."Lot Date" := ItemLedger."Posting Date";
                        BinReport.Modify()
                    end;
                end;
                // Lot Stock
                if BinReport."Lot No." <> '' then begin
                    WarehouseEntries.Reset();
                    WarehouseEntries.SetRange("Item No.", BinReport."Item No.");
                    WarehouseEntries.SetRange("Location Code", BinReport."Location Code");
                    WarehouseEntries.SetRange("Bin Code", BinReport."Bin Code");
                    WarehouseEntries.SetRange("Unit of Measure Code", BinReport."Unit of Measure Code");
                    WarehouseEntries.SetRange("Lot No.", BinReport."Lot No.");
                    if WarehouseEntries.FindSet() then begin
                        repeat
                            BinReport."Lot Stock" := BinReport."Lot Stock" + WarehouseEntries.Quantity;
                            BinReport.Modify()
                        until WarehouseEntries.Next() = 0;
                    end;
                end;
                // Bin Stock
                WarehouseEntries.Reset();
                WarehouseEntries.SetRange("Bin Code", BinReport."Bin Code");
                WarehouseEntries.SetRange("Item No.", BinReport."Item No.");
                WarehouseEntries.SetRange("Location Code", BinReport."Location Code");
                WarehouseEntries.SetRange("Unit of Measure Code", BinReport."Unit of Measure Code");
                if WarehouseEntries.FindSet() then begin
                    repeat
                        BinReport.Quantity := BinReport.Quantity + WarehouseEntries.Quantity;
                        BinReport."Quantity (Base)" := BinReport."Quantity (Base)" + WarehouseEntries."Qty. (Base)";
                        BinReport.Modify();
                    until WarehouseEntries.Next() = -0;
                end;
                // Warehouse Activity
                WarehouseActivity.Reset();
                WarehouseActivity.SetRange("Bin Code", BinReport."Bin Code");
                WarehouseActivity.SetRange("Item No.", BinReport."Item No.");
                WarehouseActivity.SetRange("Location Code", BinReport."Location Code");
                WarehouseActivity.SetRange("Unit of Measure Code", BinReport."Unit of Measure Code");
                if WarehouseActivity.FindSet() then begin
                    repeat
                        if (WarehouseActivity."Action Type" = Enum::"Warehouse Action Type"::Take) AND (WarehouseActivity."Assemble to Order" = false) then begin
                            BinReport."Pick Qty." := BinReport."Pick Qty." + WarehouseActivity.Quantity;
                            BinReport."Pick Quantity (Base)" := BinReport."Pick Quantity (Base)" + WarehouseActivity."Qty. (Base)"
                        end;
                        if (WarehouseActivity."Action Type" = Enum::"Warehouse Action Type"::Place) AND (WarehouseActivity."Assemble to Order" = false) then begin
                            BinReport."Put-away Qty." := BinReport."Put-away Qty." + WarehouseActivity.Quantity;
                            BinReport."Put-away Quantity (Base)" := BinReport."Put-away Quantity (Base)" + WarehouseActivity."Qty. (Base)"
                        end;
                        if (WarehouseActivity."Action Type" = Enum::"Warehouse Action Type"::Take) AND (WarehouseActivity."Assemble to Order" = true) AND (WarehouseActivity."ATO Component" = true) then begin
                            BinReport."ATO Components Pick Qty." := BinReport."ATO Components Pick Qty." + WarehouseActivity.Quantity;
                            BinReport."ATO Components Pick Qty (Base)" := BinReport."ATO Components Pick Qty (Base)" + WarehouseActivity."Qty. (Base)"
                        end;
                        BinReport.Modify()
                    until WarehouseActivity.Next() = 0;
                end;
                // Warehouse Journal
                WarehouseJournal.Reset();
                WarehouseJournal.SetRange("Bin Code", BinReport."Bin Code");
                WarehouseJournal.SetRange("Item No.", BinReport."Item No.");
                WarehouseJournal.SetRange("Location Code", BinReport."Location Code");
                WarehouseJournal.SetRange("Unit of Measure Code", BinReport."Unit of Measure Code");
                if WarehouseJournal.FindSet() then begin
                    repeat
                        if WarehouseJournal."Entry Type" = WarehouseJournal."Entry Type"::"Positive Adjmt." then begin
                            BinReport."Pos. Adjmt. Qty." := BinReport."Pos. Adjmt. Qty." + WarehouseJournal.Quantity;
                            BinReport."Positive Adjmt. Qty. (Base)" := BinReport."Positive Adjmt. Qty. (Base)" + WarehouseJournal."Qty. (Base)";
                        end;
                        if WarehouseJournal."Entry Type" = WarehouseJournal."Entry Type"::"Negative Adjmt." then begin
                            BinReport."Neg. Adjmt. Qty." := BinReport."Neg. Adjmt. Qty." + WarehouseJournal.Quantity;
                            BinReport."Negative Adjmt. Qty. (Base)" := BinReport."Positive Adjmt. Qty. (Base)" + WarehouseJournal."Qty. (Base)";
                        end;
                        BinReport.Modify()
                    until WarehouseJournal.Next() = 0;
                end;
                // Available quantitiy
                BinReport."Available Qty. to Take" := BinReport.Quantity - (BinReport."Pick Qty." + BinReport."ATO Components Pick Qty." + BinReport."Neg. Adjmt. Qty.");
                BinReport.Modify();
            until BinReport.Next() = 0;
        end;
    end;
    // Di bin content filter bin ini A101-2

    var
        WarehouseEntries: Record "Warehouse Entry";
        ItemLedger: Record "Item Ledger Entry";
        BinReport: Record "Bin Report";
        BinContent: Record "Bin Content";
        PK: Integer;
        WarehouseActivity: Record "Warehouse Activity Line";
        WarehouseJournal: Record "Warehouse Journal Line";
}