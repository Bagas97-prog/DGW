table 50205 Expedisi
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Expedisi Code"; code[100])
        {
            Caption = 'Expedisi Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Expedisi Name"; text[100])
        {
            Caption = 'Expedisi Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Contact"; text[100])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }
        field(4; "Phone No"; Text[30])
        {
            Caption = 'Phone No';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Expedisi Code")
        {
            Clustered = true;
        }
    }

}