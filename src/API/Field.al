page 50236 "API IT Fields"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_Fields';
    EntityCaption = 'IT_Fields';
    EntitySetCaption = 'IT_Fields';
    EntityName = 'IT_Fields';

    ODataKeyFields = SystemId;
    SourceTable = Field;

    Extensible = false;
    DelayedInsert = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Editable = false;
    DataAccessIntent = ReadOnly;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(tableNo; Rec.TableNo)
                {
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(tableName; Rec.TableName)
                {
                    ApplicationArea = All;
                }
                field(fieldName; Rec.FieldName)
                {
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field(len; Rec.Len)
                {
                    ApplicationArea = All;
                }
                field(class; Rec.Class)
                {
                    ApplicationArea = All;
                }
                field(enabled; Rec.Enabled)
                {
                    ApplicationArea = All;
                }
                field(typeName; Rec."Type Name")
                {
                    ApplicationArea = All;
                }
                field(externalName; Rec.ExternalName)
                {
                    ApplicationArea = All;
                }
                field(fieldCaption; Rec."Field Caption")
                {
                    ApplicationArea = All;
                }
                field(relationTableNo; Rec.RelationTableNo)
                {
                    ApplicationArea = All;
                }
                field(relationFieldNo; Rec.RelationFieldNo)
                {
                    ApplicationArea = All;
                }
                field(sqlDataType; Rec.SQLDataType)
                {
                    ApplicationArea = All;
                }
                field(optionString; Rec.OptionString)
                {
                    ApplicationArea = All;
                }
                field(obsoleteState; Rec.ObsoleteState)
                {
                    ApplicationArea = All;
                }
                field(obsoleteReason; Rec.ObsoleteReason)
                {
                    ApplicationArea = All;
                }
                field(dataClassification; Rec.DataClassification)
                {
                    ApplicationArea = All;
                }
                field(isPartOfPrimaryKey; Rec.IsPartOfPrimaryKey)
                {
                    ApplicationArea = All;
                }
                field(appPackageId; Rec."App Package ID")
                {
                    ApplicationArea = All;
                }
                field(appRuntimePackageId; Rec."App Runtime Package ID")
                {
                    ApplicationArea = All;
                }
                field(optimizeForTextSearch; Rec.OptimizeForTextSearch)
                {
                    ApplicationArea = All;
                }
                field(access; Rec.Access)
                {
                    ApplicationArea = All;
                }
                field(isAllowedInCustomizations; Rec.IsAllowedInCustomizations)
                {
                    ApplicationArea = All;
                }
                field(systemId; Rec.SystemId)
                {
                    ApplicationArea = All;
                }
                field(systemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
                field(systemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field(systemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}