pageextension 50201 "Sales Invoice Ext" extends "Sales Invoice"
{
    layout
    {
        addafter("Due Date")
        {
            field("Tempo Date"; Rec."Tempo Date")
            {
                Visible = false;
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter(ProformaInvoice)
        {
            action(ProformaInvoice_IT)
            {
                Caption = 'Proforma Invoice IT';
                ApplicationArea = All;
                Image = Print;
                trigger OnAction()
                var
                    SI: Record "Sales Header";
                begin
                    // if rec."Bank Account" = '' then
                    //     Error('Bank Account cant be empty!')
                    // else if Rec.Status <> Enum::"Sales Document Status"::Released then
                    //     Error('Status must be "Release"')
                    // else begin
                    SI.SetRange("No.", Rec."No.");
                    SI.FindFirst();
                    Report.Run(50202, true, true, SI);
                    // end;
                end;
            }
        }
        addafter(ProformaInvoice_Promoted)
        {
            actionref(ProformaInvoice_IT_promoted; ProformaInvoice_IT)
            {

            }
        }
    }
}