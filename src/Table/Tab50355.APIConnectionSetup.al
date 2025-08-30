table 50355 "API Connection Setup"
{

    Caption = 'API Connection Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = SystemMetadata;
        }

        field(2; "Username"; Text[100])
        {
            Caption = 'Username';
        }

        field(3; "Token Key"; Text[250])
        {
            Caption = 'Token Key';
        }

        field(4; "Base URL"; Text[250])
        {
            Caption = 'Base URL';
        }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }
}
