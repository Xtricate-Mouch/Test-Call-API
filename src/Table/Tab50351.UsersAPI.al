table 50351 UsersAPI
{
    Caption = 'Users API';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Id"; Integer)
        {
            Caption = 'Id';
        }
        field(2; "Name"; Text[100])
        {
            Caption = 'Name';
        }
        field(3; "Username"; Text[50])
        {
            Caption = 'Username';
        }
        field(4; "Email"; Text[100])
        {
            Caption = 'Email';
            ExtendedDatatype = EMail;
        }
        field(5; "Street"; Text[100])
        {
            Caption = 'Street';
        }
        field(6; "Suite"; Text[50])
        {
            Caption = 'Suite';
        }
        field(7; "City"; Text[50])
        {
            Caption = 'City';
        }
        field(8; "Zipcode"; Code[20])
        {
            Caption = 'Zipcode';
        }
        field(9; "Geo Lat"; Text[30])
        {
            Caption = 'Geo Latitude';
        }
        field(10; "Geo Lng"; Text[30])
        {
            Caption = 'Geo Longitude';
        }
        field(11; "Phone"; Text[50])
        {
            Caption = 'Phone';
        }
        field(12; "Website"; Text[100])
        {
            Caption = 'Website';
        }
        field(13; "Company Name"; Text[100])
        {
            Caption = 'Company Name';
        }
        field(14; "Catch Phrase"; Text[250])
        {
            Caption = 'Company Catch Phrase';
        }
        field(15; "Business Statement"; Text[250])
        {
            Caption = 'Company Business Statement';
        }
        field(16; Active; Boolean)
        {
            Caption = 'Active';
            DataClassification = CustomerContent;
        }

        field(17; "Web ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Id")
        {
            Clustered = true;

        }
    }
}