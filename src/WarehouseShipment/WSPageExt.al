pageextension 50205 "Warehouse Shipment Ext" extends "Warehouse Shipment"
{
    layout
    {
        // addafter(Status)
        // {
        //     field("Approval Status"; Rec."Approval Status")
        //     {
        //         ApplicationArea = All;
        //         editable = false;
        //     }
        //     field("Shipment Type"; Rec."Shipment Type")
        //     {
        //         ApplicationArea = All;
        //         trigger OnValidate()
        //         var
        //             WSLine: Record "Warehouse Shipment Line";
        //         begin
        //             if Rec."Shipment Type" <> Rec."Shipment Type"::Sales then begin
        //                 WSLine.Reset();
        //                 WSLine.SetRange("No.", Rec."No.");
        //                 WSLine.SetRange("Source Document", WSLine."Source Document"::"Sales Order");
        //                 if WSLine.FindFirst() then Error('Mohon hapus semua shipment line jika ingin mengganti shipment type.');
        //                 Rec."Customer No" := '';
        //             end;
        //             if Rec."Shipment Type" <> Rec."Shipment Type"::Internal then begin
        //                 WSLine.Reset();
        //                 WSLine.SetRange("No.", Rec."No.");
        //                 WSLine.SetFilter("Source Document", '<>%1', WSLine."Source Document"::"Sales Order");
        //                 if WSLine.FindFirst() then Error('Mohon hapus semua shipment line jika ingin mengganti shipment type.');
        //                 Rec."Customer No" := '';
        //             end;
        //         end;
        //     }
        //     field("Customer No"; Rec."Customer No")
        //     {
        //         ApplicationArea = All;
        //         trigger OnValidate()
        //         var
        //             WSLine: Record "Warehouse Shipment Line";
        //         begin
        //             if Rec."Shipment Type" <> Rec."Shipment Type"::Sales then Error('Hanya shipment type Sales yang bisa memilih customer');
        //             if Rec."Customer No" <> xRec."Customer No" then begin
        //                 WSLine.Reset();
        //                 WSLine.SetRange("No.", Rec."No.");
        //                 if WSLine.FindFirst() then Error('Mohon hapus semua shipment line jika ingin mengganti customer no.');
        //             end
        //         end;
        //     }
        //     field("SO Customer Group"; Rec."SO Customer Group")
        //     {
        //         ApplicationArea = All;
        //         editable = false;
        //     }
        //     field("Reject Notes"; Rec."Reject Notes")
        //     {
        //         ApplicationArea = All;
        //         multiline = true;
        //         editable = false;
        //         Visible = true;
        //     }
        // }
        modify("vehicle no.") { Visible = false; }
        modify("Container Name") { Visible = false; }
        addafter(General)
        {
            group(AdditionalData)
            {
                Caption = 'Additional Data';
                field("No Kendaraan"; Rec."vehicle no.")
                {
                    Caption = 'No Kendaraan';
                    ApplicationArea = All;
                }
                field("No Container"; Rec."Container Name")
                {
                    Caption = 'No Container';
                    ApplicationArea = All;
                }

                field("jenis Kendaraan"; Rec."Opsi Jenis Kendaraan")
                {
                    Caption = 'Jenis Kendaraan';
                    ApplicationArea = All;
                }
                field(Expedisi; Rec.Expedisi)
                {
                    Caption = 'Expedisi';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'SJBP Number';
                }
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
    }
    actions
    {
        modify("P&ost Shipment")
        {
            trigger OnAfterAction()
            var
                PostWS: Codeunit "Post Warehouse Shipment IT";
            begin
                // if Rec."Approval Status" <> Rec."Approval Status"::Approved then error('Approval status harus Approved untuk melakukan posting');
                PostWS.PWSHeader(rec."No.", rec.Description, rec."Opsi Jenis Kendaraan", rec.Expedisi, rec.Contact, rec."Phone No");
            end;
        }
        modify("Post and &Print")
        {
            trigger OnAfterAction()
            var
                PostWS: Codeunit "Post Warehouse Shipment IT";
            begin
                // if Rec."Approval Status" <> Rec."Approval Status"::Approved then error('Approval status harus Approved untuk melakukan posting');
                PostWS.PWSHeader(rec."No.", rec.Description, rec."Opsi Jenis Kendaraan", rec.Expedisi, rec.Contact, rec."Phone No");
            end;
        }
        // modify("Get Source Documents")
        // {
        //     Visible = true;
        //     trigger OnBeforeAction()
        //     begin
        //         If Rec."Approval Status" <> Rec."Approval Status"::Open then Error('Tidak bisa melakukan get source document karena status approval bukan open');
        //         If Rec."Shipment Type" = Rec."Shipment Type"::" " then Error('Mohon isi shipment type terlebih dahulu.');
        //         If (Rec."Shipment Type" = Rec."Shipment Type"::Sales) AND (Rec."Customer No" = '') then Error('Jika shipment type adalah sales mohon isi customer no terlebih dahulu');
        //     end;

        //     trigger OnAfterAction()
        //     begin
        //         GetSOCustomerGroup();
        //     end;
        // }
        // addafter("P&osting")
        // {
        //     group("Approval")
        //     {
        //         Caption = 'Approval';
        //         Image = Approval;
        //         action("Request Approval")
        //         {
        //             ApplicationArea = All;
        //             Image = SendApprovalRequest;
        //             Caption = 'Request Approval';
        //             trigger OnAction()
        //             begin
        //                 processApprovalIT();
        //             end;
        //         }
        //         action("Cancel Approval")
        //         {
        //             ApplicationArea = All;
        //             Image = CancelApprovalRequest;
        //             Caption = 'Cancel Approval';
        //             trigger OnAction()
        //             var
        //                 ApprovalIT: Record "Approval IT";
        //             begin
        //                 if Rec."Approval Status" <> Rec."Approval Status"::PendingApproval then Error('Tidak ada approval yang sedang pending untuk dibatalkan');
        //                 ApprovalIT.SetRange("Document No.", Rec."No.");
        //                 ApprovalIT.SetRange(Action, ApprovalIT.Action::Open);
        //                 if ApprovalIT.FindFirst() then begin
        //                     if ApprovalIT.Requester <> USERID then Error('Hanya requester %1 yang bisa membatalkan approval', ApprovalIT.Requester);
        //                     ApprovalIT.Action := ApprovalIT.Action::Canceled;
        //                     ApprovalIT."Action Time" := CURRENTDATETIME;
        //                     ApprovalIT.Modify();
        //                     Rec."Approval Status" := Rec."Approval Status"::Open;
        //                     Rec.Modify();
        //                     message('Approval berhasil dibatalkan, status approval kembali ke Open');
        //                 end
        //                 else
        //                     Error('Tidak ada approval yang sedang pending untuk dibatalkan');
        //             end;
        //         }
        //         action("ReOpen Approval")
        //         {
        //             ApplicationArea = All;
        //             Image = ReOpen;
        //             Caption = 'ReOpen Approval';
        //             trigger OnAction()
        //             begin
        //                 if Rec."Approval Status" = Rec."Approval Status"::Open then Error('Status approval sudah open, tidak bisa melakukan reopen approval');
        //                 if Rec."Approval Status" = Rec."Approval Status"::PendingApproval then Error('Status approval sedang pending, tidak bisa melakukan reopen approval');
        //                 Rec."Approval Status" := Rec."Approval Status"::Open;
        //                 Rec.Modify();
        //                 message('Reopen approval berhasil, status approval kembali ke Open');
        //             end;
        //         }
        //     }
        // }
        // addafter(Category_Category6)
        // {
        //     group(Category_Category60)
        //     {
        //         Caption = 'Approval', Comment = 'Approval actions for the document.';
        //         ShowAs = SplitButton;

        //         actionref("Request Approval_Promoted"; "Request Approval") { }
        //         actionref("Cancel Approval_Promoted"; "Cancel Approval") { }
        //         actionref("ReOpen Approval_Promoted"; "ReOpen Approval") { }
        //     }
        // }
    }

    procedure ProcessWSLine() ShipmentAmount: Decimal;
    var
        WSLine: Record "Warehouse Shipment Line";
        SOLine: Record "Sales Line";
        TotalWSSOAmount: Decimal;
    begin
        WSLine.Reset();
        WSLine.SetRange("No.", Rec."No.");
        WSLine.SetFilter("Qty. to Ship", '=%1', 0);
        if WSLine.FindFirst() then Error('Mohon hapus shipment line yang tidak memiliki qty to ship');
        WSLine.Reset();
        WSLine.SetRange("No.", Rec."No.");
        if WSLine.FindSet() then begin
            repeat
                SOLine.Get(SOLine."Document Type"::Order, WSLine."Source No.", WSLine."Source Line No.");
                TotalWSSOAmount += ((SOLine.amount / SOLine."Quantity (Base)") * WSLine."Qty. to Ship (Base)");
            until WSLine.Next() = 0;
        end
        else
            error('Shipment line tidak ditemukan, mohon buat shipment line terlebih dahulu');
        ShipmentAmount := TotalWSSOAmount;
    end;

    // procedure GetSOCustomerGroup(): Code[50];
    // var
    //     WSLine: Record "Warehouse Shipment Line";
    //     SOHead: Record "Sales Header";
    //     DimSetEntry: Record "Dimension Set Entry";
    // begin
    //     WSLine.SetRange("No.", Rec."No.");
    //     WSLine.SetRange("Source Document", WSLine."Source Document"::"Sales Order");
    //     if WSLine.FindFirst() then begin
    //         SOHead.Get(SOHead."Document Type"::Order, WSLine."Source No.");
    //         DimSetEntry.Get(SOHead."Dimension Set ID", 'CUSTGROUP');
    //         Rec."SO Customer Group" := DimSetEntry."Dimension Value Code";
    //         Rec.Modify();
    //     end;
    // end;

    // procedure ProcessApprovalIT()
    // var
    //     ApprovalIT: Record "Approval IT";
    //     DimVal: Record "Dimension Value";
    //     ApprovalMessage: Text;
    // begin
    //     ApprovalMessage := '';
    //     if Rec."SO Customer Group" = '' then GetSOCustomerGroup();
    //     if Rec."Approval Status" = Rec."Approval Status"::PendingApproval then Error('Request approval sudah pernah dilakukan, mohon tunggu hingga approval di approve atau reject');
    //     if Rec."Approval Status" = Rec."Approval Status"::Approved then Error('Request approval tidak bisa dilakukan karena status approval sudah di approve');
    //     if Rec."Approval Status" = Rec."Approval Status"::Rejected then Error('Request approval tidak bisa dilakukan karena status approval sudah di reject silahkan reopen approval terlebih dahulu');
    //     ApprovalIT.SetRange("Document No.", Rec."No.");
    //     ApprovalIT.SetRange(Action, ApprovalIT.Action::Open);
    //     if ApprovalIT.FindFirst() then Error('Request approval sudah pernah dilakukan, mohon tunggu hingga approval di approve atau reject');
    //     if Rec."SO Customer Group" = '' then Error('Mohon isi customer group terlebih dahulu, jika shipment type adalah sales maka customer group akan otomatis terisi setelah melakukan get source document');
    //     DimVal.SetRange("Dimension Code", 'CUSTGROUP');
    //     DimVal.SetRange(Code, Rec."SO Customer Group");
    //     DimVal.FindFirst();
    //     ApprovalMessage := IsNeedApprovalCheck();
    //     if ApprovalMessage <> '' then begin
    //         ApprovalIT.Init();
    //         ApprovalIT."Document No." := Rec."No.";
    //         ApprovalIT.Requester := USERID;
    //         ApprovalIT.Approver := DimVal."Approver ID"; // nanti diganti dengan approver yang sesuai
    //         ApprovalIT."Request Time" := CURRENTDATETIME;
    //         ApprovalIT.Notes := ApprovalMessage;
    //         ApprovalIT.Insert();
    //         Rec."Approval Status" := Rec."Approval Status"::PendingApproval;
    //         Rec.Modify();
    //         Message('Request approval berhasil dikirim, mohon tunggu hingga approval di approve atau reject');
    //     end
    //     else begin
    //         Rec."Approval Status" := Rec."Approval Status"::Approved;
    //         Rec.Modify();
    //         Message('Request approval berhasil dikirim, karena total amount 0 maka status approval langsung di approve');
    //     end;
    // end;

    // procedure IsNeedApprovalCheck(): Text
    // var
    //     Customer: Record Customer;
    //     SOLine: Record "Sales Line";
    //     CustLedgerEntry: Record "Cust. Ledger Entry";
    //     WhseShptLine: Record "Warehouse Shipment Line";
    //     TotalRemainingAmount: Decimal;
    //     TotalShipmentAmount: Decimal;
    //     RemainingCustomerLimit: Decimal;
    //     OldestDueDate: Date;
    //     OldestInvoiceNo: Code[20];
    //     OldestInvoiceDate: Date;
    //     OverdueDays: Integer;
    //     ApprovalMessage: Text;
    //     MessageNo: Integer;
    //     NewLine: Char;
    // begin
    //     Clear(TotalRemainingAmount);
    //     Clear(TotalShipmentAmount);
    //     Clear(OldestDueDate);
    //     Clear(OldestInvoiceNo);
    //     Clear(OldestInvoiceDate);
    //     Clear(ApprovalMessage);
    //     Clear(MessageNo);
    //     NewLine := 10;
    //     if Customer.Get(Rec."Customer No") then begin
    //         CustLedgerEntry.Reset();
    //         CustLedgerEntry.SetRange("Customer No.", Customer."No.");
    //         CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Invoice);
    //         CustLedgerEntry.SetFilter("Remaining Amt. (LCY)", '>0');
    //         if CustLedgerEntry.FindSet() then
    //             repeat
    //                 TotalRemainingAmount += CustLedgerEntry."Remaining Amt. (LCY)";
    //                 if (OldestDueDate = 0D) or (CustLedgerEntry."Due Date" < OldestDueDate) then begin
    //                     OldestDueDate := CustLedgerEntry."Due Date";
    //                     OldestInvoiceNo := CustLedgerEntry."Document No.";
    //                     OldestInvoiceDate := CustLedgerEntry."Posting Date";
    //                 end;
    //             until CustLedgerEntry.Next() = 0;
    //         if (OldestDueDate <> 0D) and (OldestDueDate < Rec."Posting Date") then begin
    //             OverdueDays := Rec."Posting Date" - OldestDueDate;
    //             MessageNo += 1;
    //             ApprovalMessage += StrSubstNo('%1. Invoice %2 tanggal %3, overdue %4 hari.', MessageNo, OldestInvoiceNo, OldestInvoiceDate, OverdueDays);
    //         end;
    //         WhseShptLine.Reset();
    //         WhseShptLine.SetRange("No.", Rec."No.");
    //         WhseShptLine.SetRange("Source Document", WhseShptLine."Source Document"::"Sales Order");
    //         if WhseShptLine.FindSet() then
    //             repeat
    //                 if SOLine.Get(SOLine."Document Type"::Order, WhseShptLine."Source No.", WhseShptLine."Source Line No.") then begin
    //                     TotalShipmentAmount += SOLine."Outstanding Amount (LCY)";
    //                 end;
    //             until WhseShptLine.Next() = 0;
    //         RemainingCustomerLimit := Customer."Credit Limit (LCY)" - (TotalRemainingAmount + TotalShipmentAmount);
    //         if RemainingCustomerLimit < 0 then begin
    //             MessageNo += 1;
    //             if ApprovalMessage <> '' then
    //                 ApprovalMessage += Format(NewLine);
    //             ApprovalMessage += StrSubstNo('%1. Credit Limit customer %2 adalah %3, ' + 'total outstanding invoice %4, ' + 'amount shipment ini %5. ' + 'Total exposure %6, sudah melebihi credit limit sebesar %7.', MessageNo, Customer.Name, Customer."Credit Limit (LCY)", TotalRemainingAmount, TotalShipmentAmount, TotalRemainingAmount + TotalShipmentAmount, Abs(RemainingCustomerLimit));
    //         end;
    //     end;
    //     exit(ApprovalMessage);
    // end;

}