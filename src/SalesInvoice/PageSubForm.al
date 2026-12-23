pageextension 50235 "Sales Invoice Subform Ext IT" extends "Sales Invoice Subform"
{
    actions
    {
        modify(GetShipmentLines)
        {
            trigger OnAfterAction()
            var
                SalesShipmentHeader: Record "Sales Shipment Header";
                // SalesOrderHeader: Record "Sales Header";
                SalesInvoiceHeader: Record "Sales Header";
                SalesInvoiceLine: Record "Sales Line";
            begin
                SalesInvoiceLine.SetRange("Document Type", SalesInvoiceLine."Document Type"::Invoice);
                SalesInvoiceLine.SetRange("Document No.", Rec."Document No.");
                SalesInvoiceLine.SetFilter("Shipment No.", '<>%1', '');

                if not SalesInvoiceLine.FindFirst() then
                    exit;

                if not SalesShipmentHeader.Get(SalesInvoiceLine."Shipment No.") then
                    exit;

                // if not SalesOrderHeader.Get(SalesOrderHeader."Document Type"::Order, SalesShipmentHeader."Order No.") then
                //     exit;

                if not SalesInvoiceHeader.Get(SalesInvoiceHeader."Document Type"::Invoice, Rec."Document No.") then
                    exit;

                SalesInvoiceHeader.Validate("Transaction Specification", SalesShipmentHeader."Transaction Specification");
                SalesInvoiceHeader.Validate("Transaction Type", SalesShipmentHeader."Transaction Type");
                SalesInvoiceHeader.Modify(true);
            end;
        }
    }
}