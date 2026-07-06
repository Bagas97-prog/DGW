table 50229 "Jenis Kendaraan"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Jenis Kendaraan Code"; Code[30])
        {
            Caption = 'Jenis Kendaraan Code';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Jenis Kendaraan Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Jenis Kendaraan Code") { }
    }
}