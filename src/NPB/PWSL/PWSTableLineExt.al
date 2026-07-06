tableextension 50206 "Post Whse. Shipment Line Ext" extends "Posted Whse. Shipment Line"
{
    fields
    {
        field(50200; "QTY BOX/JAR/DRUM"; Decimal)
        {
            Caption = 'QTY BOX/JAR/DRUM';
            DataClassification = ToBeClassified;
        }
        field(50201; "QTY PCS"; Decimal)
        {
            Caption = 'QTY PCS';
            DataClassification = ToBeClassified;
        }
        field(50202; "UOM BOX/JAR/DRUM"; Code[30])
        {
            Caption = 'UOM BOX/JAR/DRUM';
            DataClassification = ToBeClassified;
        }
    }
}