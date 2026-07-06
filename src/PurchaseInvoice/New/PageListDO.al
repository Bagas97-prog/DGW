page 50211 "DO List"
{
    Caption = 'DO List';
    PageType = List;
    // UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Sales Shipment Header";
    Editable = false;
    DeleteAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; rec."Posting Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {

            action("Attach Selected DO")
            {
                Caption = 'Attach Selected DO';
                Image = Attachments;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    DORec: Record "Sales Shipment Header";
                    PIDO: Record "Purchase Invoice DO List";
                    LineNo: Integer;
                    CheckPIDO: Boolean;
                    ErrMsg: Text;
                begin
                    CheckPIDO := false;
                    ErrMsg := '';
                    PIDO.Reset();
                    PIDO.SetRange("No PI", SetNoPurInv);
                    if PIDO.FindLast() then
                        LineNo := PIDO."Line No"
                    else
                        LineNo := 0;
                    CurrPage.SetSelectionFilter(DORec);
                    if DORec.FindSet() then begin
                        repeat
                            PIDO.Reset();
                            PIDO.SetRange("No DO", DORec."No.");
                            if PIDO.FindFirst() then begin
                                ErrMsg += DORec."No." + ';';
                                CheckPIDO := true;
                            end;
                        until DORec.Next() = 0;
                        ErrMsg += ' Has been attch';
                    end;
                    if (DORec.FindSet()) AND (CheckPIDO = false) then begin
                        repeat
                            LineNo += 10000;
                            PIDO.Init();
                            PIDO."No PI" := SetNoPurInv;
                            PIDO."No DO" := DORec."No.";
                            PIDO."Line No" := LineNo;
                            PIDO."DO Date" := DORec."Posting Date";
                            PIDO.Insert();
                        until DORec.Next() = 0;
                        CurrPage.Close();
                    end
                    else
                        Error(ErrMsg);
                end;
            }
        }
    }

    var
        SalesShipmentRec: Record "Sales Shipment Header";
        SetNoPurInv: Code[30];

    procedure DOListFilter(VendorNo: Code[20]; NoPI: Code[30])
    begin
        SalesShipmentRec.SetRange(Expedisi, VendorNo);
        SalesShipmentRec.SetRange("Invoiced Expedisi", false);
        SetNoPurInv := NoPI;
        CurrPage.SetTableView(SalesShipmentRec);
    end;
}
