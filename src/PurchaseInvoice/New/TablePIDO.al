table 50208 "Purchase Invoice DO List"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No PI"; Code[30])
        {
            Caption = 'No PI';
            DataClassification = ToBeClassified;
        }
        field(2; "No Posted PI"; Code[30])
        {
            Caption = 'No Posted PI';
            DataClassification = ToBeClassified;
        }
        field(3; "Line No"; Integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
        }
        field(4; "No DO"; Code[30])
        {
            Caption = 'No DO';
            DataClassification = ToBeClassified;
        }
        field(5; "DO Date"; Date)
        {
            Caption = 'DO Date';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "No PI", "Line No")
        {
            Clustered = true;
        }
    }

}