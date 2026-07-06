page 50216 "Report SO Request Page"
{
    PageType = card;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group("Date Filter")
            {
                field(StartDate; StartDate)
                {
                    ApplicationArea = All;
                    Caption = 'Start Date';
                }
                field(EndDate; EndDate)
                {
                    ApplicationArea = All;
                    Caption = 'End Date';
                }
            }
        }
    }

    trigger OnClosePage()
    var
        SalesHeaderRec: Record "Sales Header";
        SalesLineRec: Record "Sales Line";
        ShipmentLineRec: Record "Sales Shipment Line";
        InvoiceLineRec: Record "Sales Invoice Line";
        ReportSO: Record "Report Sales Order Progress";
        ReportSOPage: Page "Report Sales Order Progress";
        PK: Integer;
    begin
        if Confirm('Apply filter to Sales Orders?', false) then begin
            ReportSO.DeleteAll();
            PK := 0;
            SalesHeaderRec.SetRange("Document Type", Enum::"Sales Document Type"::Order);
            SalesHeaderRec.SetRange("Order Date", StartDate, EndDate);
            if SalesHeaderRec.FindSet() then begin
                repeat
                    ReportSO.Init();
                    ReportSO."Customer No" := SalesHeaderRec."Sell-to Customer No.";
                    ReportSO."Customer Name" := SalesHeaderRec."Sell-to Customer Name";
                    ReportSO."SO Number" := SalesHeaderRec."No.";
                    ReportSO.Type := 'Initial Entry';
                    SalesLineRec.Reset();
                    SalesLineRec.SetRange("Document No.", SalesHeaderRec."No.");
                    if SalesLineRec.FindSet() then begin
                        repeat
                            ReportSO."Item No" := SalesLineRec."No.";
                            ReportSO.Description := SalesLineRec.Description;
                            ReportSO."SO Quantity" := SalesLineRec.Quantity;
                            ReportSO."SO Value" := SalesLineRec.Amount;
                            ReportSO."SO Line No." := SalesLineRec."Line No.";
                            PK += 1;
                            ReportSO.PK := PK;
                            ReportSO.Insert();
                        until SalesLineRec.Next() = 0;
                    end;
                until SalesHeaderRec.Next() = 0;
            end;
            if SalesHeaderRec.FindSet() then begin
                repeat
                    ReportSO.Init();
                    ReportSO."Customer No" := SalesHeaderRec."Sell-to Customer No.";
                    ReportSO."Customer Name" := SalesHeaderRec."Sell-to Customer Name";
                    ReportSO."SO Number" := SalesHeaderRec."No.";
                    ReportSO.Type := 'Applied Entry';
                    SalesLineRec.Reset();
                    SalesLineRec.SetRange("Document No.", SalesHeaderRec."No.");
                    if SalesLineRec.FindSet() then begin
                        repeat
                            ReportSO."Item No" := SalesLineRec."No.";
                            ReportSO.Description := SalesLineRec.Description;
                            ReportSO."SO Line No." := SalesLineRec."Line No.";
                            ShipmentLineRec.Reset();
                            ShipmentLineRec.SetRange("Order No.", SalesLineRec."Document No.");
                            ShipmentLineRec.SetRange("Order Line No.", SalesLineRec."Line No.");
                            ShipmentLineRec.SetFilter(Quantity, '>0');
                            if ShipmentLineRec.FindSet() then begin
                                repeat
                                    ReportSO."DO Number" := ShipmentLineRec."Document No.";
                                    ReportSO."DO Quantity" := ShipmentLineRec.Quantity;
                                    InvoiceLineRec.Reset();
                                    InvoiceLineRec.SetRange("Shipment No.", ShipmentLineRec."Document No.");
                                    InvoiceLineRec.SetRange("Shipment Line No.", ShipmentLineRec."Line No.");
                                    if InvoiceLineRec.FindSet() then begin
                                        repeat
                                            ReportSO."Invoice Number" := InvoiceLineRec."Document No.";
                                            ReportSO."Invoice Quantity" := InvoiceLineRec.Quantity;
                                            ReportSO."Invoice Value" := InvoiceLineRec.Amount;
                                            ReportSO."Invoice Discount %" := InvoiceLineRec."Line Discount %";
                                            ReportSO."Invoice Discount Amount" := InvoiceLineRec."Line Discount Amount";
                                            PK += 1;
                                            ReportSO.PK := PK;
                                            ReportSO.Insert();
                                        until InvoiceLineRec.Next() = 0;
                                    end
                                    else begin
                                        PK += 1;
                                        ReportSO.PK := PK;
                                        ReportSO."Invoice Number" := '';
                                        ReportSO."Invoice Quantity" := 0;
                                        ReportSO."Invoice Value" := 0;
                                        ReportSO."Invoice Discount %" := 0;
                                        ReportSO."Invoice Discount Amount" := 0;
                                        ReportSO.Insert();
                                    end;
                                until ShipmentLineRec.Next() = 0;
                            end
                            else begin
                                PK += 1;
                                ReportSO.PK := PK;
                                ReportSO."DO Number" := '';
                                ReportSO."DO Quantity" := 0;
                                ReportSO."Invoice Number" := '';
                                ReportSO."Invoice Quantity" := 0;
                                ReportSO."Invoice Value" := 0;
                                ReportSO."Invoice Discount %" := 0;
                                ReportSO."Invoice Discount Amount" := 0;
                                ReportSO.Insert();
                            end;
                        until SalesLineRec.Next() = 0;
                    end;
                until SalesHeaderRec.Next() = 0;
            end;
            ReportSO.SetCurrentKey("SO Number", "SO Line No.");
            ReportSOPage.SetTableView(ReportSO);
            ReportSOPage.Run();
        end;
    end;

    var
        StartDate: Date;
        EndDate: Date;
}