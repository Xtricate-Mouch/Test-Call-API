namespace XKHMouchAPI.XKHMouchAPI;
page 50352 Power_BI_Customer_List
{
    ApplicationArea = All;
    Caption = 'API Customer List';
    PageType = List;
    SourceTable = "API Customer List";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Group)
            {
                field("No."; Rec."No.")
                { ApplicationArea = All; }
                field("API Key"; Rec."API Key")
                { ApplicationArea = All; }
                field("API Password"; Rec."API Password")
                { ApplicationArea = All; }

                field("Base URL"; Rec."Base URL")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TestConnection)
            {
                Caption = 'Test Connection';
                ApplicationArea = All;
                Image = TaxSetup;
                trigger OnAction()
                var
                    APICodeunit: Codeunit "Call API Power BI";
                begin
                    APICodeunit.TestConnection();
                end;
            }
            action(CallAPI)
            {
                Caption = 'Call API';
                ApplicationArea = All;
                Image = GetStandardJournal;
                trigger OnAction()
                var
                    APICodeunit: Codeunit "Call API Power BI";
                    Response: Text;
                begin
                    Response := APICodeunit.APIConnection('https://jsonplaceholder.typicode.com/users', 'GET', '');
                    Message(Response);
                end;
            }
        }
    }


}