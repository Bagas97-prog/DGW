page 50218 "API IT SO to Invoice Header"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_SOHeader';

    EntityCaption = 'SO Header';
    EntitySetCaption = 'SO Header';
    EntityName = 'IT_SOHeader';

    ODataKeyFields = SystemId;
    SourceTable = "Sales Header";

    Extensible = false;
    DelayedInsert = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Editable = false;
    DataAccessIntent = ReadOnly;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(documentType; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field(sellToCustomerNo; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(billToCustomerNo; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field(billToName; Rec."Bill-to Name")
                {
                    ApplicationArea = All;
                }
                field(billToName2; Rec."Bill-to Name 2")
                {
                    ApplicationArea = All;
                }
                field(billToAddress; Rec."Bill-to Address")
                {
                    ApplicationArea = All;
                }
                field(billToAddress2; Rec."Bill-to Address 2")
                {
                    ApplicationArea = All;
                }
                field(billToCity; Rec."Bill-to City")
                {
                    ApplicationArea = All;
                }
                field(billToContact; Rec."Bill-to Contact")
                {
                    ApplicationArea = All;
                }
                field(yourReference; Rec."Your Reference")
                {
                    ApplicationArea = All;
                }
                field(shipToCode; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                }
                field(shipToName; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                }
                field(shipToName2; Rec."Ship-to Name 2")
                {
                    ApplicationArea = All;
                }
                field(shipToAddress; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                }
                field(shipToAddress2; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                }
                field(shipToCity; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                }
                field(shipToContact; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                }
                field(orderDate; Rec."Order Date")
                {
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field(postingDescription; Rec."Posting Description")
                {
                    ApplicationArea = All;
                }
                field(paymentTermsCode; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    ApplicationArea = All;
                }
                field(paymentDiscountPercent; Rec."Payment Discount %")
                {
                    ApplicationArea = All;
                }
                field(pmtDiscountDate; Rec."Pmt. Discount Date")
                {
                    ApplicationArea = All;
                }
                field(shipmentMethodCode; Rec."Shipment Method Code")
                {
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(shortcutDimension1Code; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field(shortcutDimension2Code; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(customerPostingGroup; Rec."Customer Posting Group")
                {
                    ApplicationArea = All;
                }
                field(currencyCode; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field(currencyFactor; Rec."Currency Factor")
                {
                    ApplicationArea = All;
                }
                field(customerPriceGroup; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                }
                field(pricesIncludingVat; Rec."Prices Including VAT")
                {
                    ApplicationArea = All;
                }
                field(invoiceDiscCode; Rec."Invoice Disc. Code")
                {
                    ApplicationArea = All;
                }
                field(customerDiscGroup; Rec."Customer Disc. Group")
                {
                    ApplicationArea = All;
                }
                field(languageCode; Rec."Language Code")
                {
                    ApplicationArea = All;
                }
                field(formatRegion; Rec."Format Region")
                {
                    ApplicationArea = All;
                }
                field(salespersonCode; Rec."Salesperson Code")
                {
                    ApplicationArea = All;
                }
                field(orderClass; Rec."Order Class")
                {
                    ApplicationArea = All;
                }
                field(noPrinted; Rec."No. Printed")
                {
                    ApplicationArea = All;
                }
                field(onHold; Rec."On Hold")
                {
                    ApplicationArea = All;
                }
                field(appliesToDocType; Rec."Applies-to Doc. Type")
                {
                    ApplicationArea = All;
                }
                field(appliesToDocNo; Rec."Applies-to Doc. No.")
                {
                    ApplicationArea = All;
                }
                field(balAccountNo; Rec."Bal. Account No.")
                {
                    ApplicationArea = All;
                }
                field(ship; Rec.Ship)
                {
                    ApplicationArea = All;
                }
                field(invoice; Rec.Invoice)
                {
                    ApplicationArea = All;
                }
                field(printPostedDocuments; Rec."Print Posted Documents")
                {
                    ApplicationArea = All;
                }
                field(shippingNo; Rec."Shipping No.")
                {
                    ApplicationArea = All;
                }
                field(postingNo; Rec."Posting No.")
                {
                    ApplicationArea = All;
                }
                field(lastShippingNo; Rec."Last Shipping No.")
                {
                    ApplicationArea = All;
                }
                field(lastPostingNo; Rec."Last Posting No.")
                {
                    ApplicationArea = All;
                }
                field(prepaymentNo; Rec."Prepayment No.")
                {
                    ApplicationArea = All;
                }
                field(lastPrepaymentNo; Rec."Last Prepayment No.")
                {
                    ApplicationArea = All;
                }
                field(prepmtCrMemoNo; Rec."Prepmt. Cr. Memo No.")
                {
                    ApplicationArea = All;
                }
                field(lastPrepmtCrMemoNo; Rec."Last Prepmt. Cr. Memo No.")
                {
                    ApplicationArea = All;
                }
                field(vatRegistrationNo; Rec."VAT Registration No.")
                {
                    ApplicationArea = All;
                }
                field(combineShipments; Rec."Combine Shipments")
                {
                    ApplicationArea = All;
                }
                field(registrationNumber; Rec."Registration Number")
                {
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    ApplicationArea = All;
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(eu3PartyTrade; Rec."EU 3-Party Trade")
                {
                    ApplicationArea = All;
                }
                field(transactionType; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field(transportMethod; Rec."Transport Method")
                {
                    ApplicationArea = All;
                }
                field(vatCountryRegionCode; Rec."VAT Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(sellToCustomerName; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field(sellToCustomerName2; Rec."Sell-to Customer Name 2")
                {
                    ApplicationArea = All;
                }
                field(sellToAddress; Rec."Sell-to Address")
                {
                    ApplicationArea = All;
                }
                field(sellToAddress2; Rec."Sell-to Address 2")
                {
                    ApplicationArea = All;
                }
                field(sellToCity; Rec."Sell-to City")
                {
                    ApplicationArea = All;
                }
                field(sellToContact; Rec."Sell-to Contact")
                {
                    ApplicationArea = All;
                }
                field(billToPostCode; Rec."Bill-to Post Code")
                {
                    ApplicationArea = All;
                }
                field(billToCounty; Rec."Bill-to County")
                {
                    ApplicationArea = All;
                }
                field(billToCountryRegionCode; Rec."Bill-to Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(sellToPostCode; Rec."Sell-to Post Code")
                {
                    ApplicationArea = All;
                }
                field(sellToCounty; Rec."Sell-to County")
                {
                    ApplicationArea = All;
                }
                field(sellToCountryRegionCode; Rec."Sell-to Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(shipToPostCode; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                }
                field(shipToCounty; Rec."Ship-to County")
                {
                    ApplicationArea = All;
                }
                field(shipToCountryRegionCode; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field(balAccountType; Rec."Bal. Account Type")
                {
                    ApplicationArea = All;
                }
                field(exitPoint; Rec."Exit Point")
                {
                    ApplicationArea = All;
                }
                field(correction; Rec.Correction)
                {
                    ApplicationArea = All;
                }
                field(documentDate; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field(areaCode; Rec.Area)
                {
                    ApplicationArea = All;
                }
                field(transactionSpecification; Rec."Transaction Specification")
                {
                    ApplicationArea = All;
                }
                field(paymentMethodCode; Rec."Payment Method Code")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    ApplicationArea = All;
                }
                field(postingNoSeries; Rec."Posting No. Series")
                {
                    ApplicationArea = All;
                }
                field(shippingNoSeries; Rec."Shipping No. Series")
                {
                    ApplicationArea = All;
                }
                field(taxAreaCode; Rec."Tax Area Code")
                {
                    ApplicationArea = All;
                }
                field(taxLiable; Rec."Tax Liable")
                {
                    ApplicationArea = All;
                }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(reserve; Rec.Reserve)
                {
                    ApplicationArea = All;
                }
                field(appliesToId; Rec."Applies-to ID")
                {
                    ApplicationArea = All;
                }
                field(vatBaseDiscountPercent; Rec."VAT Base Discount %")
                {
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(invoiceDiscountCalculation; Rec."Invoice Discount Calculation")
                {
                    ApplicationArea = All;
                }
                field(invoiceDiscountValue; Rec."Invoice Discount Value")
                {
                    ApplicationArea = All;
                }
                field(sendIcDocument; Rec."Send IC Document")
                {
                    ApplicationArea = All;
                }
                field(icStatus; Rec."IC Status")
                {
                    ApplicationArea = All;
                }
                field(sellToIcPartnerCode; Rec."Sell-to IC Partner Code")
                {
                    ApplicationArea = All;
                }
                field(billToIcPartnerCode; Rec."Bill-to IC Partner Code")
                {
                    ApplicationArea = All;
                }
                field(icReferenceDocumentNo; Rec."IC Reference Document No.")
                {
                    ApplicationArea = All;
                }
                field(icDirection; Rec."IC Direction")
                {
                    ApplicationArea = All;
                }
                field(prepaymentPercent; Rec."Prepayment %")
                {
                    ApplicationArea = All;
                }
                field(prepaymentNoSeries; Rec."Prepayment No. Series")
                {
                    ApplicationArea = All;
                }
                field(compressPrepayment; Rec."Compress Prepayment")
                {
                    ApplicationArea = All;
                }
                field(prepaymentDueDate; Rec."Prepayment Due Date")
                {
                    ApplicationArea = All;
                }
                field(prepmtCrMemoNoSeries; Rec."Prepmt. Cr. Memo No. Series")
                {
                    ApplicationArea = All;
                }
                field(prepmtPostingDescription; Rec."Prepmt. Posting Description")
                {
                    ApplicationArea = All;
                }
                field(prepmtPmtDiscountDate; Rec."Prepmt. Pmt. Discount Date")
                {
                    ApplicationArea = All;
                }
                field(prepmtPaymentTermsCode; Rec."Prepmt. Payment Terms Code")
                {
                    ApplicationArea = All;
                }
                field(prepmtPaymentDiscountPercent; Rec."Prepmt. Payment Discount %")
                {
                    ApplicationArea = All;
                }
                field(quoteNo; Rec."Quote No.")
                {
                    ApplicationArea = All;
                }
                field(quoteValidUntilDate; Rec."Quote Valid Until Date")
                {
                    ApplicationArea = All;
                }
                field(quoteSentToCustomer; Rec."Quote Sent to Customer")
                {
                    ApplicationArea = All;
                }
                field(quoteAccepted; Rec."Quote Accepted")
                {
                    ApplicationArea = All;
                }
                field(quoteAcceptedDate; Rec."Quote Accepted Date")
                {
                    ApplicationArea = All;
                }
                field(jobQueueStatus; Rec."Job Queue Status")
                {
                    ApplicationArea = All;
                }
                field(jobQueueEntryId; Rec."Job Queue Entry ID")
                {
                    ApplicationArea = All;
                }
                field(companyBankAccountCode; Rec."Company Bank Account Code")
                {
                    ApplicationArea = All;
                }
                field(incomingDocumentEntryNo; Rec."Incoming Document Entry No.")
                {
                    ApplicationArea = All;
                }
                field(altVatRegistrationNo; Rec."Alt. VAT Registration No.")
                {
                    ApplicationArea = All;
                }
                field(altGenBusPostingGroup; Rec."Alt. Gen. Bus Posting Group")
                {
                    ApplicationArea = All;
                }
                field(altVatBusPostingGroup; Rec."Alt. VAT Bus Posting Group")
                {
                    ApplicationArea = All;
                }
                field(isTest; Rec.IsTest)
                {
                    ApplicationArea = All;
                }
                field(sellToPhoneNo; Rec."Sell-to Phone No.")
                {
                    ApplicationArea = All;
                }
                field(sellToEMail; Rec."Sell-to E-Mail")
                {
                    ApplicationArea = All;
                }
                field(journalTemplName; Rec."Journal Templ. Name")
                {
                    ApplicationArea = All;
                }
                field(vatReportingDate; Rec."VAT Reporting Date")
                {
                    ApplicationArea = All;
                }
                field(rcvdFromCountRegionCode; Rec."Rcvd.-from Count./Region Code")
                {
                    ApplicationArea = All;
                }
                field(shipToPhoneNo; Rec."Ship-to Phone No.")
                {
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                }
                field(paymentServiceSetId; Rec."Payment Service Set ID")
                {
                    ApplicationArea = All;
                }
                field(directDebitMandateId; Rec."Direct Debit Mandate ID")
                {
                    ApplicationArea = All;
                }
                field(docNoOccurrence; Rec."Doc. No. Occurrence")
                {
                    ApplicationArea = All;
                }
                field(campaignNo; Rec."Campaign No.")
                {
                    ApplicationArea = All;
                }
                field(sellToContactNo; Rec."Sell-to Contact No.")
                {
                    ApplicationArea = All;
                }
                field(billToContactNo; Rec."Bill-to Contact No.")
                {
                    ApplicationArea = All;
                }
                field(opportunityNo; Rec."Opportunity No.")
                {
                    ApplicationArea = All;
                }
                field(sellToCustomerTemplCode; Rec."Sell-to Customer Templ. Code")
                {
                    ApplicationArea = All;
                }
                field(billToCustomerTemplCode; Rec."Bill-to Customer Templ. Code")
                {
                    ApplicationArea = All;
                }
                field(responsibilityCenter; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field(shippingAdvice; Rec."Shipping Advice")
                {
                    ApplicationArea = All;
                }
                field(postingFromWhseRef; Rec."Posting from Whse. Ref.")
                {
                    ApplicationArea = All;
                }
                field(requestedDeliveryDate; Rec."Requested Delivery Date")
                {
                    ApplicationArea = All;
                }
                field(promisedDeliveryDate; Rec."Promised Delivery Date")
                {
                    ApplicationArea = All;
                }
                field(shippingTime; Rec."Shipping Time")
                {
                    ApplicationArea = All;
                }
                field(outboundWhseHandlingTime; Rec."Outbound Whse. Handling Time")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                }
                field(receive; Rec.Receive)
                {
                    ApplicationArea = All;
                }
                field(returnReceiptNo; Rec."Return Receipt No.")
                {
                    ApplicationArea = All;
                }
                field(returnReceiptNoSeries; Rec."Return Receipt No. Series")
                {
                    ApplicationArea = All;
                }
                field(lastReturnReceiptNo; Rec."Last Return Receipt No.")
                {
                    ApplicationArea = All;
                }
                field(priceCalculationMethod; Rec."Price Calculation Method")
                {
                    ApplicationArea = All;
                }
                field(allowLineDisc; Rec."Allow Line Disc.")
                {
                    ApplicationArea = All;
                }
                field(getShipmentUsed; Rec."Get Shipment Used")
                {
                    ApplicationArea = All;
                }
                field(assignedUserId; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                }
                field(close; Rec.Close)
                {
                    ApplicationArea = All;
                }
                field(discountLevel5Amount; Rec."Discount Level 5 (Amount)")
                {
                    ApplicationArea = All;
                }
                field(monthFolder; Rec.MonthFolder)
                {
                    ApplicationArea = All;
                }
                field(dayFolder; Rec.DayFolder)
                {
                    ApplicationArea = All;
                }
                field(incotermMethodCode; Rec."Incoterm Method Code")
                {
                    ApplicationArea = All;
                }
                field(parentCustomerCode; Rec."Parent Customer Code")
                {
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    ApplicationArea = All;
                }
                field(endingDate; Rec."Ending Date")
                {
                    ApplicationArea = All;
                }
                field(parentCustomerName; Rec."Parent Customer Name")
                {
                    ApplicationArea = All;
                }
                field(notes; Rec.Notes)
                {
                    ApplicationArea = All;
                }
                field(areaName; Rec."Area Name")
                {
                    ApplicationArea = All;
                }
                field(bankAccount; Rec."Bank Account")
                {
                    ApplicationArea = All;
                }
                field(bankAccountNo; Rec."Bank Account No")
                {
                    ApplicationArea = All;
                }
                field(bankBranchNo; Rec."Bank Branch No.")
                {
                    ApplicationArea = All;
                }
                field(selectedBso; Rec."Selected BSO")
                {
                    ApplicationArea = All;
                }
                field(pajakAddress; Rec."Pajak Address")
                {
                    ApplicationArea = All;
                }
                field(pajakAddressCode; Rec."Pajak Address Code")
                {
                    ApplicationArea = All;
                }
                field(systemId; Rec.SystemId)
                {
                    ApplicationArea = All;
                }
                field(systemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
                field(systemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field(systemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}