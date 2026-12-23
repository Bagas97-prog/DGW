tableextension 50219 "Item Ext" extends Item
{
    fields
    {
        field(50200; "Harga Matpro (Est)"; Decimal)
        {
            Caption = 'Harga Matpro (Est)';
            DataClassification = ToBeClassified;
        }
        field(50201; "Matpro Bundling"; Boolean)
        {
            Caption = 'Matpro Bundling';
            DataClassification = ToBeClassified;
        }
    }

}