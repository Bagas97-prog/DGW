pageextension 50233 "Item Card Ext" extends "Item Card"
{
    layout
    {
        addafter("Material Promosi")
        {
            field("Harga Matpro (Est)"; Rec."Harga Matpro (Est)")
            {
                Caption = 'Harga Matpro (Est)';
                ApplicationArea = All;
            }
            field("Matpro Bundling"; Rec."Matpro Bundling")
            {
                ApplicationArea = All;
            }

        }
    }
    actions
    {
        addafter(Templates)
        {
            action(ChangeLot)
            {
                Caption = 'Change Lot';
                ApplicationArea = All;
                Image = Change;

                trigger OnAction()
                begin
                    If Rec."Item Tracking Code" = '' then begin
                        Rec."Item Tracking Code" := 'LOTALL';
                        Message('If masuk');
                        Rec.Modify();
                    end
                    else begin
                        Rec."Item Tracking Code" := '';
                        Message('masuk else');
                        Rec.Modify();
                    end;
                end;
            }
        }
    }
}