pageextension 50237 "Users Ext" extends Users
{
    layout
    {
        addafter("Authentication Email")
        {
            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
            }
            field(SystemModifiedAt; Rec.SystemModifiedAt)
            {
                ApplicationArea = All;
            }
        }
    }
}