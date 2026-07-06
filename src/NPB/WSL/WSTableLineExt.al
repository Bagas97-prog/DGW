tableextension 50203 "Warehouse Shipmennt Line Ext" extends "Warehouse Shipment Line"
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
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."), Code = filter('BOX|JAR|DRUM'));
        }
    }
}