table 50353 Power_BI_Customer_List
{
    Caption = 'Power_BI_Customer_List';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Customer_Name"; Text[100])
        {
            Caption = 'Customer Name';
            DataClassification = CustomerContent;
        }
        field(2; "Customer_No"; Code[20])
        {
            Caption = 'Customer No';
            DataClassification = CustomerContent;
        }
        field(3; "Credit_Limit"; Decimal)
        {
            Caption = 'Credit Limit';
            DataClassification = CustomerContent;
        }
        field(4; "Balance_Due"; Decimal)
        {
            Caption = 'Balance Due';
            DataClassification = CustomerContent;
        }
        field(5; "Posting_Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = CustomerContent;
        }
        field(6; "Cust_Ledger_Entry_No"; Integer)
        {
            Caption = 'Cust. Ledger Entry No';
            DataClassification = SystemMetadata;
        }
        field(7; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
        }
        field(8; "Amount_LCY"; Decimal)
        {
            Caption = 'Amount (LCY)';
            DataClassification = CustomerContent;
        }
        field(9; "Transaction_No"; Integer)
        {
            Caption = 'Transaction No';
            DataClassification = SystemMetadata;
        }
        field(10; "Entry_No"; Integer)
        {
            Caption = 'Entry No';
            DataClassification = SystemMetadata;
        }
        field(11; "Admin API Token"; Code[50])
        {
            DataClassification = SystemMetadata;
        }
        field(12; "API Key"; Code[50])
        {
            DataClassification = SystemMetadata;
        }
        field(13; "API Password"; Code[50])
        {
            DataClassification = SystemMetadata;
        }
        field(14; "Base URL"; Code[100])
        {
            DataClassification = SystemMetadata;
        }
    }

    keys
    {
        key(PK; "Entry_No")
        {
            Clustered = true;
        }
    }
}
