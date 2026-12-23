pageextension 50230 "Sales Order Subform Ext" extends "Sales Order Subform"
{
    layout
    {
        // addafter("Gen. Bus. Posting Group")
        // {
        //     field("Item Group"; Rec."Item Group")
        //     {
        //         ApplicationArea = All;
        //     }
        //     field("Product Group"; Rec."Product Group")
        //     {
        //         ApplicationArea = All;
        //     }
        //     field("Bahan Aktif"; Rec."Bahan Aktif")
        //     {
        //         ApplicationArea = All;
        //     }
        // }
        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                MatproReq: Record "Matpro Request";
                SalesLine: Record "Sales Line";
            begin
                MatproReq.SetRange("Matpro Request Line No", Rec."Matpro Request Line No");
                MatproReq.SetRange("Matpro Request No", Rec."Matpro Request No");

                if MatproReq.FindFirst() then begin
                    SalesLine.Reset();
                    SalesLine.SetRange("Matpro Request No", Rec."Matpro Request No");
                    SalesLine.SetRange("Matpro Request Line No", Rec."Matpro Request Line No");
                    // SalesLine.SetFilter("Line No.", '<>%1', Rec."Line No.");
                    SalesLine.CalcSums(Quantity);
                    // TotalQty := SalesLine.Quantity + Rec.Quantity;
                    if SalesLine.Quantity > MatproReq.Quantity then
                        Error('Quantity melebihi Matpro Request');
                    MatproReq."Remaining Quantity" := MatproReq.Quantity - SalesLine.Quantity;
                    MatproReq.Modify();
                end;
            end;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            Var
                DefDim: Record "Default Dimension";
                SOHead: Record "Sales Header";
            begin
                // message(Rec."No.");
                // DefDim.Reset();
                // DefDim.SetRange("Table ID", Database::Item);
                // DefDim.SetRange("No.", Rec."No.");
                // DefDim.SetFilter("Dimension Code", 'ITEMGROUP');
                // if DefDim.FindFirst() then
                //     Rec."Item Group" := DefDim."Dimension Value Code";
                // DefDim.Reset();
                // DefDim.SetRange("Table ID", Database::Item);
                // DefDim.SetRange("No.", Rec."No.");
                // DefDim.SetFilter("Dimension Code", 'PRODUCT');
                // if DefDim.FindFirst() then
                //     Rec."Product Group" := DefDim."Dimension Value Code";
                // DefDim.Reset();
                // DefDim.SetRange("Table ID", Database::Item);
                // DefDim.SetRange("No.", Rec."No.");
                // DefDim.SetFilter("Dimension Code", 'BAHANAKTIF');
                // if DefDim.FindFirst() then
                //     Rec."Bahan Aktif" := DefDim."Dimension Value Code";
                SOHead.Get(Rec."Document Type", Rec."Document No.");
                if SOHead."Currency Code" = 'USD' then begin
                    Rec.Validate("VAT Prod. Posting Group", 'NOVAT');
                    Rec.Modify();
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
                    // MatproReq.SetRange(Status, MatproReq.Status::Released);
                    MatproReq.SetFilter(Status, '<>%1&<>%2&<>%3', MatproReq.Status::Canceled, MatproReq.Status::Completed, MatproReq.Status::Closed);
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
                                SalesLine.validate("Location Code", 'JBK-WMS');
                                SalesLine."Matpro Request No" := MatproReq."Matpro Request No";
                                SalesLine."Matpro Request Line No" := MatproReq."Matpro Request Line No";
                                SalesLine.Modify(true);
                                SalesLine.Reset();
                                SalesLine.SetRange("Matpro Request No", MatproReq."Matpro Request No");
                                SalesLine.SetRange("Matpro Request Line No", MatproReq."Matpro Request Line No");
                                SalesLine.CalcSums(Quantity);
                                MatproReq."Remaining Quantity" := MatproReq.Quantity - SalesLine.Quantity;
                                MatproReq.Modify();
                            until MatproReq.Next() = 0;
                        end;
                    end;
                end;
            }
        }
    }
    trigger OnDeleteRecord(): Boolean
    var
        MatproReq: Record "Matpro Request";
        SalesLine: Record "Sales Line";
    begin
        MatproReq.SetRange("Matpro Request Line No", Rec."Matpro Request Line No");
        MatproReq.SetRange("Matpro Request No", Rec."Matpro Request No");

        if MatproReq.FindFirst() then begin
            SalesLine.Reset();
            SalesLine.SetRange("Matpro Request No", Rec."Matpro Request No");
            SalesLine.SetRange("Matpro Request Line No", Rec."Matpro Request Line No");
            // SalesLine.SetFilter("Line No.", '<>%1', Rec."Line No.");
            SalesLine.CalcSums(Quantity);
            // TotalQty := SalesLine.Quantity + Rec.Quantity;
            if SalesLine.Quantity > MatproReq.Quantity then
                Error('Quantity melebihi Matpro Request');
            MatproReq."Remaining Quantity" := MatproReq.Quantity - (SalesLine.Quantity - Rec.Quantity);
            MatproReq.Modify();
        end;
        exit(true);
    end;
}