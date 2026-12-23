pageextension 50204 "Sales Order Card Extension" extends "Sales Order"
{
    layout
    {
        modify("Currency Code")
        {
            trigger OnAfterValidate()
            var
                SOLines: Record "Sales Line";
                Customer: Record Customer;
                Item: Record Item;
            begin
                validateLines();
            end;
        }
        addafter("Work Description")
        {
            field(Notes; Rec.Notes)
            {
                ApplicationArea = All;
                MultiLine = true;
            }
            field("Selected BSO"; Rec."Selected BSO")
            {
                ApplicationArea = All;
            }
            field(GetApproveTime; GetApproveTime())
            {
                Caption = 'SO Approved Date';
                ApplicationArea = All;
            }
        }
        addafter("Sell-to Customer Name")
        {
            field("Gen. Bus. Posting Group IT"; Rec."Gen. Bus. Posting Group")
            {
                ApplicationArea = All;
            }

        }
        addafter("Area")
        {
            field("Area Name"; Rec."Area Name")
            {
                ApplicationArea = All;
                MultiLine = true;
            }
        }
        addafter("Posting Date")
        {
            field("Tempo Type"; Rec."Tempo Type")
            {
                ApplicationArea = All;
            }
        }
        modify("Area")
        {
            Editable = true;
            trigger OnAfterValidate()
            var
                Areas: Record "Area";
            begin
                Areas.Reset();
                Areas.SetRange(Code, rec."Area");
                if Areas.FindFirst() then rec."Area Name" := Areas.Text;
            end;
        }

    }
    actions
    {
        modify(Reopen)
        {
            trigger OnAfterAction()
            var
                SO: Page "Sales Order";
            begin
                Rec.Modify(true);
                SO.SetRecord(Rec);
                CurrPage.Close();
                SO.Run();
            end;
        }
        addlast(processing)
        {
            action(TranslateDescription)
            {
                Caption = 'Translate Work Description';
                ApplicationArea = All;
                Image = Language;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                    TranslatedText: Text;
                begin
                    Rec.TestField("Your Reference"); // Pastikan field tidak kosong
                    TranslatedText := TranslateText(Rec."Your Reference", 'id', 'en'); // Contoh: Indo ke English
                    Message('Translation: %1', TranslatedText);
                end;
            }
            action(CopyLinesFromBSO)
            {
                Caption = 'Copy BSO Lines';
                ApplicationArea = All;
                Image = Copy;

                trigger OnAction()
                var
                    CopyDocMgt: Codeunit "Copy Document Mgt.";
                    FromDocType: Enum "Sales Document Type From";
                    SalLine: Record "Sales Line";
                begin
                    if Rec."Selected BSO" = '' then
                        Error('Selected BSO belum diisi.');

                    FromDocType := FromDocType::"Blanket Order";

                    CopyDocMgt.CopySalesDoc(
                        FromDocType,
                        Rec."Selected BSO",
                        Rec);
                    Message('Sales Lines berhasil dicopy dari BSO.');
                end;
            }
            action(InsertLine)
            {
                Caption = 'Insert Lines';
                ApplicationArea = All;
                Image = Insert;

                trigger OnAction()
                var
                    SalesLine: Record "Sales Line";
                    ItemRec: Record Item;
                    LineNo: Integer;
                    BSOH: Record "Sales Header";
                    BSOL: Record "Sales Line";
                begin
                    if Rec."Selected BSO" = '' then
                        Error('Selected BSO tidak boleh kosong.');
                    if not ItemRec.Get(Rec."Selected BSO") then
                        Error('%1 tidak ditemukan.', Rec."Selected BSO");

                    BSOL.Reset();
                    BSOL.SetRange("Document Type", Enum::"Sales Document Type"::"Blanket Order");
                    BSOL.SetRange("Document No.", Rec."Selected BSO");
                    if BSOL.FindSet() then begin
                        repeat
                            SalesLine.Reset();
                            SalesLine.SetRange("Document Type", Rec."Document Type");
                            SalesLine.SetRange("Document No.", Rec."No.");
                            if SalesLine.FindLast() then
                                LineNo := SalesLine."Line No." + 10000
                            else
                                LineNo := 10000;
                            SalesLine.Init();
                            SalesLine."Document Type" := Rec."Document Type";
                            SalesLine."Document No." := Rec."No.";
                            SalesLine."Line No." := LineNo;
                            SalesLine.Type := SalesLine.Type::Item;
                            SalesLine."Selected BSO No." := BSOL."Document No.";
                            SalesLine."Selected BSO Line No." := BSOL."Line No.";
                            SalesLine.Validate("No.", BSOL."No.");
                            SalesLine.Validate(Quantity, 1);
                            SalesLine.Validate("Unit Price", BSOL."Unit Price");
                            SalesLine.Insert(true);
                        until BSOL.Next() = 0;
                    end;
                    Message('Line berhasil ditambahkan.');
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        if Rec.Status <> Enum::"Sales Document Status"::Open then
            CurrPage.Editable(false)
        else
            CurrPage.Editable(true);
    end;

    local procedure TranslateText(SourceText: Text; SourceLang: Text; TargetLang: Text): Text
    var
        Client: HttpClient;
        Response: HttpResponseMessage;
        Content: Text;
        JToken: JsonObject;
        ApiUrl: Text;
        StatusCode: Integer;
        Translation: JsonToken;
    begin
        ApiUrl := 'https://lingva.ml/api/v1/' + SourceLang + '/' + TargetLang + '/' + EncodeUrl(SourceText);

        if not Client.Get(ApiUrl, Response) then
            exit('ERROR: API Request Failed');

        StatusCode := Response.HttpStatusCode();
        if StatusCode <> 200 then
            exit('ERROR: HTTP ' + Format(StatusCode));

        Response.Content().ReadAs(Content);
        if not JToken.ReadFrom(Content) then
            exit('ERROR: JSON Parse Failed');

        if JToken.Get('translation', Translation) then
            exit(Translation.AsValue().AsText());

        exit('ERROR: Translation Failed');
    end;

    local procedure EncodeUrl(InputText: Text): Text
    var
        OutputText: Text;
    begin
        OutputText := InputText;
        OutputText := StrSubstNo(OutputText, '%20', ' ');
        OutputText := StrSubstNo(OutputText, '%2C', ',');
        OutputText := StrSubstNo(OutputText, '%3F', '?');
        OutputText := StrSubstNo(OutputText, '%21', '!');
        exit(OutputText);
    end;

    local procedure GetApproveTime(): Date
    var
        ApproveEntry: Record "Approval Entry";
    begin
        if Rec.Status = Enum::"Sales Document Status"::Released then begin
            ApproveEntry.Reset();
            ApproveEntry.SetRange("Document No.", Rec."No.");
            ApproveEntry.SetRange(Status, Enum::"Approval Status"::Approved);
            if ApproveEntry.FindLast() then
                exit(DT2Date(ApproveEntry."Last Date-Time Modified"));
            exit(0D);
        end;
        exit(0D);
    end;

    local procedure ValidateLines()
    var
        SOLines: Record "Sales Line";
        Customer: Record Customer;
        Item: Record Item;
    begin
        if Rec."Currency Code" = 'USD' then begin
            Rec.Validate("VAT Bus. Posting Group", 'NONPKP');
            SOLines.Reset();
            SOLines.SetRange("Document Type", Rec."Document Type");
            SOLines.SetRange("Document No.", Rec."No.");
            if SOLines.FindSet() then begin
                repeat
                    SOLines.Validate("VAT Prod. Posting Group", 'NOVAT');
                    SOLines.Modify(true);
                until SOLines.Next() = 0;
            end;
        end else begin
            Customer.Get(Rec."Sell-to Customer No.");
            Rec.Validate("VAT Bus. Posting Group", Customer."VAT Bus. Posting Group");
            SOLines.Reset();
            SOLines.SetRange("Document Type", Rec."Document Type");
            SOLines.SetRange("Document No.", Rec."No.");
            if SOLines.FindSet() then begin
                repeat
                    Item.Get(SOLines."No.");
                    SOLines.Validate("VAT Prod. Posting Group", Item."VAT Prod. Posting Group");
                    SOLines.Modify(true);
                until SOLines.Next() = 0;
            end;
        end;
    end;
}