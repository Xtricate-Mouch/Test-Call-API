table 50352 MouchTable
{
    Caption = 'MouchTable';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[10])
        {
            Caption = 'No.';
        }
        field(2; Name; Code[20])
        {
            Caption = 'Name';
        }
        field(3; username; Code[10])
        {
            Caption = 'username';
        }
        field(4; Gender; Code[10])
        {
            Caption = 'Gender';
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
