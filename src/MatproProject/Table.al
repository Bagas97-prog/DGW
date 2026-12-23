table 50230 "Matpro Request"
{
    DataClassification = ToBeClassified;
    fields
    {
        field(1; "Matpro Request No"; Code[30])
        {
            Caption = 'Matpro Request No';
            DataClassification = ToBeClassified;
        }
        field(2; "Matpro Request Line No"; Integer)
        {
            Caption = 'Matpro Request Line No';
            DataClassification = ToBeClassified;
        }
        field(3; "SKU"; Code[50])
        {
            Caption = 'SKU';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get(SKU) then
                    Rec.Description := Item.Description
                else
                    Rec.Description := '';
            end;
        }
        field(4; "Description"; Text[200])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(5; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }
        field(6; "Quantity SO"; Decimal)
        {
            Caption = 'Quantity SO';
            FieldClass = FlowField;
            CalcFormula = sum("Sales Line"."Quantity" where("Matpro Request No" = field("Matpro Request No"), "Matpro Request Line No" = field("Matpro Request Line No")));
        }
        field(7; "Quantity Shipped"; Decimal)
        {
            Caption = 'Quantity Shipped';
            FieldClass = FlowField;
            CalcFormula = sum("Sales Line"."Quantity Shipped" where("Matpro Request No" = field("Matpro Request No"), "Matpro Request Line No" = field("Matpro Request Line No")));
        }
        field(8; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = " ","Released","Canceled","Partial Received","Completed","Closed";
            // OptionMembers = " ","Released","Canceled","Partial Received","In Progress","Completed";
        }
        field(9; "Remaining Quantity"; Decimal)
        {
            Caption = 'Remaining Quantity';
            DataClassification = ToBeClassified;
        }
        field(10; "Quantity Received"; Decimal)
        {
            Caption = 'QuantityReceived';
            DataClassification = ToBeClassified;
        }
        field(11; "PIC"; Text[100])
        {
            Caption = 'PIC';
            DataClassification = ToBeClassified;
        }
        field(12; "Profit Center"; Text[100])
        {
            Caption = 'Profit Center';
            DataClassification = ToBeClassified;
        }
        field(13; "Request Date"; Date)
        {
            Caption = 'Request Date';
            DataClassification = ToBeClassified;
        }
        field(14; "Approved Date"; Date)
        {
            Caption = 'Approved Date';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Matpro Request No", "Matpro Request Line No")
        {
            Clustered = true;
        }
    }
    local procedure CountRemainingQty()
    begin

    end;
}