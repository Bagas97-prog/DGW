table 50217 "IT Tempt Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "No WS"; Code[50])
        {
            Caption = 'No WS';
            DataClassification = ToBeClassified;
        }
        field(3; "No PWS"; Code[50])
        {
            Caption = 'No PWS';
            DataClassification = ToBeClassified;
        }
        field(4; "No DO"; Code[50])
        {
            Caption = 'No DO';
            DataClassification = ToBeClassified;
        }
        field(5; "Jenis Kendaraan"; Code[50])
        {
            Caption = 'Jenis Kendaraan';
            DataClassification = ToBeClassified;
        }
        field(6; "Expedisi"; Code[100])
        {
            Caption = 'Expedisi';
            DataClassification = ToBeClassified;
        }
        field(7; "SJBP"; Text[300])
        {
            Caption = 'SJBP';
            DataClassification = ToBeClassified;
        }


    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

}