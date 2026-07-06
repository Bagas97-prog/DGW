pageextension 50208 "Purchase Invoice Ext IT" extends "Purchase Invoice"
{
    // layout
    // {
    //     addafter(PurchLines)
    //     {
    //         part(CustomPILines; "Purchase Invoice DO List")
    //         {
    //             ApplicationArea = Basic, Suite;
    //             UpdatePropagation = Both;
    //             SubPageLink = "No PI" = Field("No.");
    //         }
    //     }
    // }
    // actions
    // {
    //     addbefore(CopyDocument)
    //     {
    //         action(GetDO)
    //         {
    //             ApplicationArea = Suite;
    //             Caption = 'Get DO';
    //             Image = CopyDocument;
    //             ToolTip = 'Get DO information from another Sales Shipment document to this document.';

    //             trigger OnAction()
    //             var
    //                 SalesShipmentPage: Page "DO List";
    //             begin
    //                 SalesShipmentPage.DOListFilter(Rec."Buy-from Vendor No.", Rec."No.");
    //                 SalesShipmentPage.Run();
    //             end;
    //         }
    //     }
    //     addbefore(CopyDocument_Promoted)
    //     {
    //         actionref(GtDO_promoted; GetDO)
    //         {

    //         }
    //     }
    //     modify(Post)
    //     {
    //         trigger OnAfterAction()
    //         var
    //             PostWS: Codeunit "Post Warehouse Shipment";
    //         begin
    //             PostWS.PurchaseInvoiceChageDOExpedisiStatus(Rec."No.")
    //         end;
    //     }
    // }
}