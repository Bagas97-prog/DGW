codeunit 50202 "Debug IT Bagas"
{
    // [EventSubscriber(ObjectType::Table, Database::"Item Ledger Entry", 'OnBeforeVerifyOnInventory', '', false, false)]
    // local procedure OnBeforeVerifyOnInventory(
    //     var ItemLedgerEntry: Record "Item Ledger Entry";
    //     var IsHandled: Boolean;
    //     ErrorMessageText: Text)
    // var
    //     ReservEntry: Record "Reservation Entry";
    //     DebugText: Text;
    // begin
    //     DebugText :=
    //         'DEBUG IT Bagas\' +
    //         'Error: %1\' +
    //         'Entry No: %2\' +
    //         'Item No: %3\' +
    //         'Entry Type: %4\' +
    //         'Qty: %5\' +
    //         'Remaining Qty: %6\' +
    //         'Open: %7\' +
    //         'Positive: %8\' +
    //         'Location: %9\' +
    //         'Lot: %10\' +
    //         'Posting Date: %11';

    //     Message(
    //         DebugText,
    //         ErrorMessageText,
    //         ItemLedgerEntry."Entry No.",
    //         ItemLedgerEntry."Item No.",
    //         Format(ItemLedgerEntry."Entry Type"),
    //         ItemLedgerEntry.Quantity,
    //         ItemLedgerEntry."Remaining Quantity",
    //         Format(ItemLedgerEntry.Open),
    //         Format(ItemLedgerEntry.Positive),
    //         ItemLedgerEntry."Location Code",
    //         ItemLedgerEntry."Lot No.",
    //         Format(ItemLedgerEntry."Posting Date")
    //     );

    //     ReservEntry.Reset();
    //     ReservEntry.SetRange("Item No.", ItemLedgerEntry."Item No.");
    //     ReservEntry.SetRange("Lot No.", ItemLedgerEntry."Lot No.");

    //     if ReservEntry.FindSet() then
    //         repeat
    //             Message(
    //                 'RESERVATION\' +
    //                 'Entry No: %1\' +
    //                 'Source ID: %2\' +
    //                 'Source Ref No: %3\' +
    //                 'Location: %4\' +
    //                 'Lot No: %5\' +
    //                 'Quantity: %6\' +
    //                 'Quantity Base: %7',
    //                 ReservEntry."Entry No.",
    //                 ReservEntry."Source ID",
    //                 ReservEntry."Source Ref. No.",
    //                 ReservEntry."Location Code",
    //                 ReservEntry."Lot No.",
    //                 ReservEntry.Quantity,
    //                 ReservEntry."Quantity (Base)"
    //             );
    //         until ReservEntry.Next() = 0;
    // end;
}