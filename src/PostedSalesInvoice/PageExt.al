pageextension 50215 "Posted Sales Invoice Ext IT" extends "Posted Sales Invoice"
{
    layout
    {
        addafter("Due Date")
        {
            field("Tempo Date"; Rec."Tempo Date")
            {
                ApplicationArea = All;
            }

        }
    }
    // actions
    // {
    //     addafter(Print)
    //     {
    //         action(PrintInvoiceIT)
    //         {
    //             Caption = 'Proforma Invoice IT';
    //             ApplicationArea = All;
    //             Image = Print;
    //             trigger OnAction()
    //             var
    //                 SI: Record "Sales Header";
    //             ReportSelection: Integer;
    //             begin
    //                 SI.SetRange("No.", Rec."No.");
    //                 SI.FindFirst();
    //                 ReportSelection := Report.RunModal(50202, true, true);

    //                 // **Kalau user menutup request page, hentikan proses**
    //                 if ReportSelection <> Action::LookupOK then
    //                     exit;

    //                 // **Jalankan report setelah request page**
    //                 Report.Run(50202, false, true, SI);
    //             end;
    //         }
    //     }
    //     addafter(Print_Promoted)
    //     {
    //         actionref(PrintInvoiceIT_promoted; PrintInvoiceIT)
    //         {

    //         }
    //     }
    // }
}