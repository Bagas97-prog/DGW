table 50212 "Tempo Type"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Tempo Type"; Code[30])
        {
            Caption = 'Tempo Type';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Tempo Type")
        {
            Clustered = true;
        }
    }

}