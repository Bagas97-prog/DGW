page 50217 "API IT SO to Invoice Line"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_SOLines';

    EntityCaption = 'SO Line';
    EntitySetCaption = 'SO Lines';
    EntityName = 'IT_SOLine';

    ODataKeyFields = SystemId;
    SourceTable = "Sales Line";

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
                field(documentNo; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(postingGroup; Rec."Posting Group")
                {
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field(outstandingQuantity; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                }
                field(qtyToInvoice; Rec."Qty. to Invoice")
                {
                    ApplicationArea = All;
                }
                field(qtyToShip; Rec."Qty. to Ship")
                {
                    ApplicationArea = All;
                }
                field(unitPrice; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field(unitCostLcy; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                }
                field(vatPercent; Rec."VAT %")
                {
                    ApplicationArea = All;
                }
                field(lineDiscountPercent; Rec."Line Discount %")
                {
                    ApplicationArea = All;
                }
                field(lineDiscountAmount; Rec."Line Discount Amount")
                {
                    ApplicationArea = All;
                }
                field(amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field(amountIncludingVat; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                }
                field(allowInvoiceDisc; Rec."Allow Invoice Disc.")
                {
                    ApplicationArea = All;
                }
                field(grossWeight; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                }
                field(netWeight; Rec."Net Weight")
                {
                    ApplicationArea = All;
                }
                field(unitsPerParcel; Rec."Units per Parcel")
                {
                    ApplicationArea = All;
                }
                field(unitVolume; Rec."Unit Volume")
                {
                    ApplicationArea = All;
                }
                field(applToItemEntry; Rec."Appl.-to Item Entry")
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
                field(customerPriceGroup; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                }
                field(jobNo; Rec."Job No.")
                {
                    ApplicationArea = All;
                }
                field(workTypeCode; Rec."Work Type Code")
                {
                    ApplicationArea = All;
                }
                field(recalculateInvoiceDisc; Rec."Recalculate Invoice Disc.")
                {
                    ApplicationArea = All;
                }
                field(outstandingAmount; Rec."Outstanding Amount")
                {
                    ApplicationArea = All;
                }
                field(qtyShippedNotInvoiced; Rec."Qty. Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                }
                field(shippedNotInvoiced; Rec."Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                }
                field(quantityShipped; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                }
                field(quantityInvoiced; Rec."Quantity Invoiced")
                {
                    ApplicationArea = All;
                }
                field(shipmentNo; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                }
                field(shipmentLineNo; Rec."Shipment Line No.")
                {
                    ApplicationArea = All;
                }
                field(profitPercent; Rec."Profit %")
                {
                    ApplicationArea = All;
                }
                field(billToCustomerNo; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field(invDiscountAmount; Rec."Inv. Discount Amount")
                {
                    ApplicationArea = All;
                }
                field(purchaseOrderNo; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                }
                field(purchOrderLineNo; Rec."Purch. Order Line No.")
                {
                    ApplicationArea = All;
                }
                field(dropShipment; Rec."Drop Shipment")
                {
                    ApplicationArea = All;
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(vatCalculationType; Rec."VAT Calculation Type")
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
                field(attachedToLineNo; Rec."Attached to Line No.")
                {
                    ApplicationArea = All;
                }
                field(exitPoint; Rec."Exit Point")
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
                field(taxCategory; Rec."Tax Category")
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
                field(taxGroupCode; Rec."Tax Group Code")
                {
                    ApplicationArea = All;
                }
                field(vatClauseCode; Rec."VAT Clause Code")
                {
                    ApplicationArea = All;
                }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(currencyCode; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field(outstandingAmountLcy; Rec."Outstanding Amount (LCY)")
                {
                    ApplicationArea = All;
                }
                field(shippedNotInvoicedLcy; Rec."Shipped Not Invoiced (LCY)")
                {
                    ApplicationArea = All;
                }
                field(shippedNotInvLcyNoVat; Rec."Shipped Not Inv. (LCY) No VAT")
                {
                    ApplicationArea = All;
                }
                field(reserve; Rec.Reserve)
                {
                    ApplicationArea = All;
                }
                field(blanketOrderNo; Rec."Blanket Order No.")
                {
                    ApplicationArea = All;
                }
                field(blanketOrderLineNo; Rec."Blanket Order Line No.")
                {
                    ApplicationArea = All;
                }
                field(vatBaseAmount; Rec."VAT Base Amount")
                {
                    ApplicationArea = All;
                }
                field(unitCost; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                }
                field(systemCreatedEntry; Rec."System-Created Entry")
                {
                    ApplicationArea = All;
                }
                field(lineAmount; Rec."Line Amount")
                {
                    ApplicationArea = All;
                }
                field(vatDifference; Rec."VAT Difference")
                {
                    ApplicationArea = All;
                }
                field(invDiscAmountToInvoice; Rec."Inv. Disc. Amount to Invoice")
                {
                    ApplicationArea = All;
                }
                field(vatIdentifier; Rec."VAT Identifier")
                {
                    ApplicationArea = All;
                }
                field(icPartnerRefType; Rec."IC Partner Ref. Type")
                {
                    ApplicationArea = All;
                }
                field(icPartnerReference; Rec."IC Partner Reference")
                {
                    ApplicationArea = All;
                }
                field(prepaymentPercent; Rec."Prepayment %")
                {
                    ApplicationArea = All;
                }
                field(prepmtLineAmount; Rec."Prepmt. Line Amount")
                {
                    ApplicationArea = All;
                }
                field(prepmtAmtInv; Rec."Prepmt. Amt. Inv.")
                {
                    ApplicationArea = All;
                }
                field(prepmtAmtInclVat; Rec."Prepmt. Amt. Incl. VAT")
                {
                    ApplicationArea = All;
                }
                field(prepaymentAmount; Rec."Prepayment Amount")
                {
                    ApplicationArea = All;
                }
                field(prepmtVatBaseAmt; Rec."Prepmt. VAT Base Amt.")
                {
                    ApplicationArea = All;
                }
                field(prepaymentVatPercent; Rec."Prepayment VAT %")
                {
                    ApplicationArea = All;
                }
                field(prepmtVatCalcType; Rec."Prepmt. VAT Calc. Type")
                {
                    ApplicationArea = All;
                }
                field(prepaymentVatIdentifier; Rec."Prepayment VAT Identifier")
                {
                    ApplicationArea = All;
                }
                field(prepaymentTaxAreaCode; Rec."Prepayment Tax Area Code")
                {
                    ApplicationArea = All;
                }
                field(prepaymentTaxLiable; Rec."Prepayment Tax Liable")
                {
                    ApplicationArea = All;
                }
                field(prepaymentTaxGroupCode; Rec."Prepayment Tax Group Code")
                {
                    ApplicationArea = All;
                }
                field(prepmtAmtToDeduct; Rec."Prepmt Amt to Deduct")
                {
                    ApplicationArea = All;
                }
                field(prepmtAmtDeducted; Rec."Prepmt Amt Deducted")
                {
                    ApplicationArea = All;
                }
                field(prepaymentLine; Rec."Prepayment Line")
                {
                    ApplicationArea = All;
                }
                field(prepmtAmountInvInclVat; Rec."Prepmt. Amount Inv. Incl. VAT")
                {
                    ApplicationArea = All;
                }
                field(prepmtAmountInvLcy; Rec."Prepmt. Amount Inv. (LCY)")
                {
                    ApplicationArea = All;
                }
                field(icPartnerCode; Rec."IC Partner Code")
                {
                    ApplicationArea = All;
                }
                field(prepmtVatAmountInvLcy; Rec."Prepmt. VAT Amount Inv. (LCY)")
                {
                    ApplicationArea = All;
                }
                field(prepaymentVatDifference; Rec."Prepayment VAT Difference")
                {
                    ApplicationArea = All;
                }
                field(prepmtVatDiffToDeduct; Rec."Prepmt VAT Diff. to Deduct")
                {
                    ApplicationArea = All;
                }
                field(prepmtVatDiffDeducted; Rec."Prepmt VAT Diff. Deducted")
                {
                    ApplicationArea = All;
                }
                field(icItemReferenceNo; Rec."IC Item Reference No.")
                {
                    ApplicationArea = All;
                }
                field(pmtDiscountAmount; Rec."Pmt. Discount Amount")
                {
                    ApplicationArea = All;
                }
                field(prepmtPmtDiscountAmount; Rec."Prepmt. Pmt. Discount Amount")
                {
                    ApplicationArea = All;
                }
                field(lineDiscountCalculation; Rec."Line Discount Calculation")
                {
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                }
                field(qtyToAssembleToOrder; Rec."Qty. to Assemble to Order")
                {
                    ApplicationArea = All;
                }
                field(qtyToAsmToOrderBase; Rec."Qty. to Asm. to Order (Base)")
                {
                    ApplicationArea = All;
                }
                field(jobTaskNo; Rec."Job Task No.")
                {
                    ApplicationArea = All;
                }
                field(jobContractEntryNo; Rec."Job Contract Entry No.")
                {
                    ApplicationArea = All;
                }
                field(deferralCode; Rec."Deferral Code")
                {
                    ApplicationArea = All;
                }
                field(returnsDeferralStartDate; Rec."Returns Deferral Start Date")
                {
                    ApplicationArea = All;
                }
                field(selectedAllocAccountNo; Rec."Selected Alloc. Account No.")
                {
                    ApplicationArea = All;
                }
                field(allocationAccountNo; Rec."Allocation Account No.")
                {
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field(planned; Rec.Planned)
                {
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                }
                field(outstandingQtyBase; Rec."Outstanding Qty. (Base)")
                {
                    ApplicationArea = All;
                }
                field(qtyToInvoiceBase; Rec."Qty. to Invoice (Base)")
                {
                    ApplicationArea = All;
                }
                field(qtyToShipBase; Rec."Qty. to Ship (Base)")
                {
                    ApplicationArea = All;
                }
                field(qtyShippedNotInvdBase; Rec."Qty. Shipped Not Invd. (Base)")
                {
                    ApplicationArea = All;
                }
                field(qtyShippedBase; Rec."Qty. Shipped (Base)")
                {
                    ApplicationArea = All;
                }
                field(qtyInvoicedBase; Rec."Qty. Invoiced (Base)")
                {
                    ApplicationArea = All;
                }
                field(faPostingDate; Rec."FA Posting Date")
                {
                    ApplicationArea = All;
                }
                field(depreciationBookCode; Rec."Depreciation Book Code")
                {
                    ApplicationArea = All;
                }
                field(deprUntilFaPostingDate; Rec."Depr. until FA Posting Date")
                {
                    ApplicationArea = All;
                }
                field(duplicateInDepreciationBook; Rec."Duplicate in Depreciation Book")
                {
                    ApplicationArea = All;
                }
                field(useDuplicationList; Rec."Use Duplication List")
                {
                    ApplicationArea = All;
                }
                field(responsibilityCenter; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field(outOfStockSubstitution; Rec."Out-of-Stock Substitution")
                {
                    ApplicationArea = All;
                }
                field(originallyOrderedNo; Rec."Originally Ordered No.")
                {
                    ApplicationArea = All;
                }
                field(originallyOrderedVarCode; Rec."Originally Ordered Var. Code")
                {
                    ApplicationArea = All;
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                }
                field(nonstock; Rec.Nonstock)
                {
                    ApplicationArea = All;
                }
                field(purchasingCode; Rec."Purchasing Code")
                {
                    ApplicationArea = All;
                }
                field(specialOrder; Rec."Special Order")
                {
                    ApplicationArea = All;
                }
                field(specialOrderPurchaseNo; Rec."Special Order Purchase No.")
                {
                    ApplicationArea = All;
                }
                field(specialOrderPurchLineNo; Rec."Special Order Purch. Line No.")
                {
                    ApplicationArea = All;
                }
                field(itemReferenceNo; Rec."Item Reference No.")
                {
                    ApplicationArea = All;
                }
                field(itemReferenceUnitOfMeasure; Rec."Item Reference Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field(itemReferenceType; Rec."Item Reference Type")
                {
                    ApplicationArea = All;
                }
                field(itemReferenceTypeNo; Rec."Item Reference Type No.")
                {
                    ApplicationArea = All;
                }
                field(completelyShipped; Rec."Completely Shipped")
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
                field(plannedDeliveryDate; Rec."Planned Delivery Date")
                {
                    ApplicationArea = All;
                }
                field(plannedShipmentDate; Rec."Planned Shipment Date")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                }
                field(allowItemChargeAssignment; Rec."Allow Item Charge Assignment")
                {
                    ApplicationArea = All;
                }
                field(returnQtyToReceive; Rec."Return Qty. to Receive")
                {
                    ApplicationArea = All;
                }
                field(returnQtyToReceiveBase; Rec."Return Qty. to Receive (Base)")
                {
                    ApplicationArea = All;
                }
                field(returnQtyRcdNotInvd; Rec."Return Qty. Rcd. Not Invd.")
                {
                    ApplicationArea = All;
                }
                field(retQtyRcdNotInvdBase; Rec."Ret. Qty. Rcd. Not Invd.(Base)")
                {
                    ApplicationArea = All;
                }
                field(returnRcdNotInvd; Rec."Return Rcd. Not Invd.")
                {
                    ApplicationArea = All;
                }
                field(returnRcdNotInvdLcy; Rec."Return Rcd. Not Invd. (LCY)")
                {
                    ApplicationArea = All;
                }
                field(returnQtyReceived; Rec."Return Qty. Received")
                {
                    ApplicationArea = All;
                }
                field(returnQtyReceivedBase; Rec."Return Qty. Received (Base)")
                {
                    ApplicationArea = All;
                }
                field(applFromItemEntry; Rec."Appl.-from Item Entry")
                {
                    ApplicationArea = All;
                }
                field(bomItemNo; Rec."BOM Item No.")
                {
                    ApplicationArea = All;
                }
                field(returnReceiptNo; Rec."Return Receipt No.")
                {
                    ApplicationArea = All;
                }
                field(returnReceiptLineNo; Rec."Return Receipt Line No.")
                {
                    ApplicationArea = All;
                }
                field(returnReasonCode; Rec."Return Reason Code")
                {
                    ApplicationArea = All;
                }
                field(copiedFromPostedDoc; Rec."Copied From Posted Doc.")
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
                field(customerDiscGroup; Rec."Customer Disc. Group")
                {
                    ApplicationArea = All;
                }
                field(subtype; Rec.Subtype)
                {
                    ApplicationArea = All;
                }
                field(priceDescription; Rec."Price description")
                {
                    ApplicationArea = All;
                }
                field(discountLevel1TopPercent; Rec."Discount Level 1 (TOP) %")
                {
                    ApplicationArea = All;
                }
                field(discLevel2AdditionalPercent; Rec."Disc. Level 2 (Additional) %")
                {
                    ApplicationArea = All;
                }
                field(discLevel3DiscGroupPercent; Rec."Disc. Level 3 (Disc. Group) %")
                {
                    ApplicationArea = All;
                }
                field(discLevel4MatProAmt; Rec."Disc. Level 4 (Mat. Pro.) Amt")
                {
                    ApplicationArea = All;
                }
                field(discLevel5Amount; Rec."Disc. Level 5 (Amount)")
                {
                    ApplicationArea = All;
                }
                field(discDefaultNonLevelPercent; Rec."Disc. default non level (%)")
                {
                    ApplicationArea = All;
                }
                field(originalQtyReturnOrder; Rec."Original Qty. Return Order")
                {
                    ApplicationArea = All;
                }
                field(materialPromosi; Rec."Material Promosi")
                {
                    ApplicationArea = All;
                }
                field(materialPromosiAllocation; Rec."Material Promosi Allocation")
                {
                    ApplicationArea = All;
                }
                field(remQtyBlanketOrder; Rec."Rem. Qty. Blanket Order")
                {
                    ApplicationArea = All;
                }
                field(keterangan; Rec.Keterangan)
                {
                    ApplicationArea = All;
                }
                field(selectedBsoNo; Rec."Selected BSO No.")
                {
                    ApplicationArea = All;
                }
                field(selectedBsoLineNo; Rec."Selected BSO Line No.")
                {
                    ApplicationArea = All;
                }
                field(bonus; Rec.Bonus)
                {
                    ApplicationArea = All;
                }
                field(gtsTaxDppNilaiLain; Rec."GTS Tax DPP Nilai Lain")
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