namespace XKHMouchAPI.XKHMouchAPI;
using System.Text;

pageextension 50351 TestHttpCleint extends CustomerTestAPI
{
    actions
    {
        addfirst(processing)
        {
            action(TestHttpClient)
            {
                ApplicationArea = All;
                Caption = 'TestHttpClient', comment = 'NLB="YourLanguageCaption"';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Info;

                trigger OnAction()
                begin
                    CallVendorList();
                end;
            }
        }
    }
    procedure CallVendorList()
    var
        HttpClient: HttpClient;
        HttpRequest: HttpRequestMessage;
        HttpResponse: HttpResponseMessage;
        Headers: HttpHeaders; // <-- Add this
        ResponseText: Text;
        UserName: Text;
        Password: Text;
        AuthHeader: Text;
        Base64: Codeunit "Base64 Convert";
    begin
        UserName := 'Admin'; // BC On-Prem user
        Password := 'Xtricate@2025';
        AuthHeader := 'Basic ' + Base64.ToBase64(UserName + ':' + Password);

        HttpRequest.SetRequestUri('http://xtr-support:2048/BCP-200-C02/ODataV4/Company(''CRONUS%20TEST%2020250114'')/Power_BI_Vendor_List');
        HttpRequest.Method := 'GET';
        // Use a variable for headers
        HttpRequest.GetHeaders(Headers);
        Headers.Add('Authorization', AuthHeader);
        Headers.Add('Accept', 'application/json');

        if HttpClient.Send(HttpRequest, HttpResponse) then begin
            HttpResponse.Content().ReadAs(ResponseText);
            Message('Response: %1', ResponseText);
        end else
            Error('Failed to call On-Prem BC service.');
    end;
}