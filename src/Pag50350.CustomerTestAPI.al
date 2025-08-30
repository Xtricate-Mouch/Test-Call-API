namespace XKHMouchAPI.XKHMouchAPI;

using Microsoft.Sales.Customer;

page 50350 CustomerTestAPI
{
    ApplicationArea = All;
    Caption = 'Test API from MouchAPI';
    PageType = Card;
    SourceTable = Customer;
    UsageCategory = Administration;

    actions
    {
        area(Processing)
        {
            action(TestOnPremCall)
            {
                Caption = 'Get Mouch from On-Prem';
                Image = Customer;
                // Promoted = true;
                // PromotedCategory = Process;


                trigger OnAction()
                var
                    Result: Text;
                begin
                    GetMouchFromOnPrem(1);
                end;
            }
        }
    }
    procedure GetMouchFromOnPrem(Id: Integer)
    var
        Client: HttpClient;
        Response: HttpResponseMessage;
        Result: Text;
    begin
        Client.DefaultRequestHeaders.Clear();
        Client.DefaultRequestHeaders.Add('Authorization', 'Basic <Base64UserPass>');

        if Client.Get('https://jsonplaceholder.typicode.com/users' + Format(Id) + ')', Response) then begin
            Response.Content.ReadAs(Result);
            Message(Result); // JSON returned from On-Prem
        end else
            Error('Failed to connect to On-Prem BC');
    end;

}
