pageextension 50229 "Posted Whse. Receipt Ext" extends "Posted Whse. Receipt"
{
    layout
    {
        addafter("External Document Number")
        {
            field(Contact; Rec.Contact)
            {
                Caption = 'Contact (Cikande)';
                ApplicationArea = All;
            }
            field("Phone No"; Rec."Phone No")
            {
                Caption = 'Phone No (Cikande)';
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("&Print_Promoted")
        {
            group(Cikande)
            {
                actionref("&Print_Promoted_Cikande"; PrintCikande) { }
            }

        }
        addafter("&Print")
        {
            action(PrintCikande)
            {
                Caption = 'Print';
                Image = Print;
                ApplicationArea = All;

                trigger OnAction()
                var
                    ReportLayoutSelection: Record "Report Layout Selection";
                    PWR: Record "Posted Whse. Receipt Header";
                begin
                    ReportLayoutSelection.SetTempLayoutSelected('PWR Cikande');
                    PWR.SetRange("No.", Rec."No.");
                    PWR.FindFirst();
                    Report.RunModal(
                        Report::PostWhseReceipt,
                        true,
                        true,
                        PWR
                    );
                end;
            }
        }
    }
}