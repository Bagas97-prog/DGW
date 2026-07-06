table 50211 "Incoterm IT"
{
    DataClassification = ToBeClassified;
    Permissions =
        tabledata "Incoterm IT" = RIMD;

    fields
    {
        field(1; "Code"; Code[30])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }

}