reportextension 50204 "Post PSI Modified Ext" extends "Post. Sales Invoice Modified"
{
    dataset
    {
        add("Sales Invoice Header")
        {
            column(Tempo_Date; "Tempo Date") { }
        }
    }
}