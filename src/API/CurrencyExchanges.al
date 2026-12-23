page 50278 "API Currency_Exchanges"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_Currency_Exchanges';

    EntityCaption = 'Currency_Exchanges';
    EntitySetCaption = 'Currency_Exchanges';
    EntityName = 'IT_Currency_Exchanges';

    ODataKeyFields = SystemId;
    SourceTable = "Currency Exchange Rate";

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
                field(startingDate; Rec."Starting Date")
                {
                    ApplicationArea = All;
                }
                field(currencyCode; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field(RelExchRateAmt; Rec."Relational Exch. Rate Amount")
                {
                    ApplicationArea = All;
                }
                field(RelAdjmtExchRateAmt; Rec."Relational Adjmt Exch Rate Amt")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}