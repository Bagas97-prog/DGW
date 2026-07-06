codeunit 50203 NewPostDialog
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", 'OnBeforeConfirmPost', '', false, false)]
    local procedure OnBeforeConfirmPost(var PurchaseHeader: Record "Purchase Header"; var HideDialog: Boolean; var IsHandled: Boolean; var DefaultOption: Integer);
    begin
        HideDialog := true;
        NewConfirmPost(PurchaseHeader)
    end;

    local procedure NewConfirmPost(var PurchaseHeader: Record "Purchase Header"): Boolean
    var
        Selection: Integer;
        ConfirmManagement: Codeunit "Confirm Management";
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
        ReceiveInvoiceQst: Label '&Receive';
        // ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        NothingToPostErr: Label 'There is nothing to post.';
    begin
        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::Order:
                begin
                    Selection := StrMenu(ReceiveInvoiceQst, 1);
                    PurchaseHeader.Receive := Selection in [1, 3];
                    PurchaseHeader.Invoice := Selection in [2, 3];
                    if Selection = 0 then
                        exit(false);
                end;
            // PurchaseHeader."Document Type"::"Return Order":
            //     begin
            //         Selection := StrMenu(ShipInvoiceQst, 1);
            //         if Selection = 0 then
            //             exit(false);
            //         PurchaseHeader.Receive := Selection in [1, 3];
            //         PurchaseHeader.Invoice := Selection in [2, 3];
            //     end
            else
                if not ConfirmManagement.GetResponseOrDefault(
                     StrSubstNo(PostConfirmQst, LowerCase(Format(PurchaseHeader."Document Type"))), true)
                then
                    exit(false);
        end;
        PurchaseHeader."Print Posted Documents" := false;
        exit(true);
    end;
}