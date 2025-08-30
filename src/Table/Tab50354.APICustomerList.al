table 50354 "API Customer List"
{
    Caption = 'API Customer List';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Admin API Token"; Code[50])
        {
            DataClassification = SystemMetadata;
        }
        field(3; "API Key"; Code[50])
        {
            DataClassification = SystemMetadata;
        }
        field(4; "API Password"; Code[50])
        {
            DataClassification = SystemMetadata;
        }
        field(5; "Base URL"; Code[50])
        {
            DataClassification = SystemMetadata;
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
}
