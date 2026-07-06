pageextension 50230 "Sales Order Subform Ext" extends "Sales Order Subform"
{
    layout
    {
        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                MatproReq: Record "Matpro Request";
                SalesLine: Record "Sales Line";
                TotalQty: Decimal;
            begin
                MatproReq.SetRange("Matpro Request Line No", Rec."Matpro Request Line No");
                MatproReq.SetRange("Matpro Request No", Rec."Matpro Request No");

                if MatproReq.FindFirst() then begin
                    SalesLine.Reset();
                    SalesLine.SetRange("Matpro Request No", Rec."Matpro Request No");
                    SalesLine.SetRange("Matpro Request Line No", Rec."Matpro Request Line No");
                    SalesLine.SetFilter("Line No.", '<>%1', Rec."Line No.");
                    SalesLine.CalcSums(Quantity);
                    TotalQty := SalesLine.Quantity + Rec.Quantity;
                    if TotalQty > MatproReq.Quantity then
                        Error('Quantity melebihi Matpro Request');
                    MatproReq."Remaining Quantity" := MatproReq.Quantity - TotalQty;
                    MatproReq.Modify();
                end;
            end;
        }
    }
    actions
    {
        addlast(processing)
        {
            action(GetMatproRequest)
            {
                Caption = 'Get Matpro Request';
                ApplicationArea = All;
                Image = CopyDocument;
                trigger OnAction()
                var
                    MatproReq: Record "Matpro Request";
                    MatproReqPage: Page "Matpro Request";
                    SalesLine: Record "Sales Line";
                    NextLineNo: Integer;
                begin
                    MatproReq.Reset();
                    MatproReq.SetRange(Status, MatproReq.Status::Released);
                    MatproReq.SetFilter("Remaining Quantity", '> %1', 0);
                    MatproReqPage.SetTableView(MatproReq);
                    MatproReqPage.SetRecord(MatproReq);
                    MatproReqPage.LookupMode(true);
                    if MatproReqPage.RunModal() = Action::LookupOK then begin
                        MatproReqPage.SetSelectionFilter(MatproReq);
                        if MatproReq.FindSet() then begin
                            repeat
                                SalesLine.SetRange("Document Type", Rec."Document Type");
                                SalesLine.SetRange("Document No.", Rec."Document No.");
                                if SalesLine.FindLast() then
                                    NextLineNo := SalesLine."Line No." + 10000
                                else
                                    NextLineNo := 10000;
                                SalesLine.Init();
                                SalesLine."Document Type" := Rec."Document Type";
                                SalesLine."Document No." := Rec."Document No.";
                                SalesLine."Line No." := NextLineNo;
                                SalesLine.Insert(true);
                                SalesLine.Validate(Type, SalesLine.Type::Item);
                                SalesLine.Validate("No.", MatproReq.SKU);
                                SalesLine.Validate(Quantity, MatproReq."Remaining Quantity");
                                SalesLine."Matpro Request No" := MatproReq."Matpro Request No";
                                SalesLine."Matpro Request Line No" := MatproReq."Matpro Request Line No";
                                SalesLine.Modify(true);
                                MatproReq."Remaining Quantity" := 0;
                            until MatproReq.Next() = 0;
                        end;
                    end;
                end;
            }
        }
    }
}