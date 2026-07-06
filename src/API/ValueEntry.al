page 50224 "API Value Entry"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_ValueEntries';
    EntityCaption = 'IT_ValueEntry';
    EntitySetCaption = 'IT_ValueEntries';
    EntityName = 'IT_ValueEntry';

    ODataKeyFields = SystemId;
    SourceTable = "Value Entry";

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
                field(entryNo; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field(itemLedgerEntryType; Rec."Item Ledger Entry Type")
                {
                    ApplicationArea = All;
                }
                field(sourceNo; Rec."Source No.")
                {
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(inventoryPostingGroup; Rec."Inventory Posting Group")
                {
                    ApplicationArea = All;
                }
                field(sourcePostingGroup; Rec."Source Posting Group")
                {
                    ApplicationArea = All;
                }
                field(itemLedgerEntryNo; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                }
                field(valuedQuantity; Rec."Valued Quantity")
                {
                    ApplicationArea = All;
                }
                field(itemLedgerEntryQuantity; Rec."Item Ledger Entry Quantity")
                {
                    ApplicationArea = All;
                }
                field(invoicedQuantity; Rec."Invoiced Quantity")
                {
                    ApplicationArea = All;
                }
                field(costPerUnit; Rec."Cost per Unit")
                {
                    ApplicationArea = All;
                }
                field(salesAmountActual; Rec."Sales Amount (Actual)")
                {
                    ApplicationArea = All;
                }
                field(itemRegisterNo; Rec."Item Register No.")
                {
                    ApplicationArea = All;
                }
                field(siftBucketNo; Rec."SIFT Bucket No.")
                {
                    ApplicationArea = All;
                }
                field(salespersPurchCode; Rec."Salespers./Purch. Code")
                {
                    ApplicationArea = All;
                }
                field(discountAmount; Rec."Discount Amount")
                {
                    ApplicationArea = All;
                }
                field(userId; Rec."User ID")
                {
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    ApplicationArea = All;
                }
                field(appliesToEntry; Rec."Applies-to Entry")
                {
                    ApplicationArea = All;
                }
                field(globalDimension1Code; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field(globalDimension2Code; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    ApplicationArea = All;
                }
                field(costAmountActual; Rec."Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                }
                field(costPostedToGl; Rec."Cost Posted to G/L")
                {
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    ApplicationArea = All;
                }
                field(dropShipment; Rec."Drop Shipment")
                {
                    ApplicationArea = All;
                }
                field(journalBatchName; Rec."Journal Batch Name")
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
                field(documentDate; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field(costAmountActualAcy; Rec."Cost Amount (Actual) (ACY)")
                {
                    ApplicationArea = All;
                }
                field(costPostedToGlAcy; Rec."Cost Posted to G/L (ACY)")
                {
                    ApplicationArea = All;
                }
                field(costPerUnitAcy; Rec."Cost per Unit (ACY)")
                {
                    ApplicationArea = All;
                }
                field(documentType; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field(documentLineNo; Rec."Document Line No.")
                {
                    ApplicationArea = All;
                }
                field(vatReportingDate; Rec."VAT Reporting Date")
                {
                    ApplicationArea = All;
                }
                field(orderType; Rec."Order Type")
                {
                    ApplicationArea = All;
                }
                field(orderNo; Rec."Order No.")
                {
                    ApplicationArea = All;
                }
                field(orderLineNo; Rec."Order Line No.")
                {
                    ApplicationArea = All;
                }
                field(expectedCost; Rec."Expected Cost")
                {
                    ApplicationArea = All;
                }
                field(itemChargeNo; Rec."Item Charge No.")
                {
                    ApplicationArea = All;
                }
                field(valuedByAverageCost; Rec."Valued By Average Cost")
                {
                    ApplicationArea = All;
                }
                field(partialRevaluation; Rec."Partial Revaluation")
                {
                    ApplicationArea = All;
                }
                field(inventoriable; Rec.Inventoriable)
                {
                    ApplicationArea = All;
                }
                field(valuationDate; Rec."Valuation Date")
                {
                    ApplicationArea = All;
                }
                field(entryType; Rec."Entry Type")
                {
                    ApplicationArea = All;
                }
                field(varianceType; Rec."Variance Type")
                {
                    ApplicationArea = All;
                }
                field(purchaseAmountActual; Rec."Purchase Amount (Actual)")
                {
                    ApplicationArea = All;
                }
                field(purchaseAmountExpected; Rec."Purchase Amount (Expected)")
                {
                    ApplicationArea = All;
                }
                field(salesAmountExpected; Rec."Sales Amount (Expected)")
                {
                    ApplicationArea = All;
                }
                field(costAmountExpected; Rec."Cost Amount (Expected)")
                {
                    ApplicationArea = All;
                }
                field(costAmountNonInvtbl; Rec."Cost Amount (Non-Invtbl.)")
                {
                    ApplicationArea = All;
                }
                field(costAmountExpectedAcy; Rec."Cost Amount (Expected) (ACY)")
                {
                    ApplicationArea = All;
                }
                field(costAmountNonInvtblAcy; Rec."Cost Amount (Non-Invtbl.)(ACY)")
                {
                    ApplicationArea = All;
                }
                field(expectedCostPostedToGl; Rec."Expected Cost Posted to G/L")
                {
                    ApplicationArea = All;
                }
                field(expCostPostedToGlAcy; Rec."Exp. Cost Posted to G/L (ACY)")
                {
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                }
                field(jobNo; Rec."Job No.")
                {
                    ApplicationArea = All;
                }
                field(jobTaskNo; Rec."Job Task No.")
                {
                    ApplicationArea = All;
                }
                field(jobLedgerEntryNo; Rec."Job Ledger Entry No.")
                {
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    ApplicationArea = All;
                }
                field(adjustment; Rec.Adjustment)
                {
                    ApplicationArea = All;
                }
                field(averageCostException; Rec."Average Cost Exception")
                {
                    ApplicationArea = All;
                }
                field(capacityLedgerEntryNo; Rec."Capacity Ledger Entry No.")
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
                field(returnReasonCode; Rec."Return Reason Code")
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