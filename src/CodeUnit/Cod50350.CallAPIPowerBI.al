namespace XKHMouchAPI.XKHMouchAPI;
using System.Integration;
using System.Text;
using System.IO;
codeunit 50350 "Call API Power BI"
{
    var
        CustomerSetup: Record "API Customer List";
        JsonBuffer: Record "JSON Buffer" temporary;
        JsonObject: JsonObject;
        JsonVariant: JsonObject;
        JsonOptions: JsonObject;
        ResponseText: Text;
        JsonText: Text;
        HttpClient: HttpClient;
        HttpContent: HttpContent;
        HttpHeaders: HttpHeaders;
        HttpResponseMessage: HttpResponseMessage;

    procedure APIConnection(APIURL: Text; APIMethod: Code[10]; JsonBody: Text): Text
    var
        ResponseText: Text;
        HttpHeaders: HttpHeaders;
    begin
        ClearHttp();
        GetCustomerSetup();

        HttpClient.DefaultRequestHeaders().Add('Authorization', GetBasicAuthorization());
        HttpClient.DefaultRequestHeaders().Add('X-Shopify-Access-Token', CustomerSetup."Admin API Token");

        HttpContent.WriteFrom(JsonBody);
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');

        CASE APIMethod OF
            'POST':
                HttpClient.Post(APIURL, HttpContent, HttpResponseMessage);
            'GET':
                HttpClient.Get(APIURL, HttpResponseMessage);
            'PUT':
                HttpClient.Put(APIURL, HttpContent, HttpResponseMessage);
            ELSE
                Error('HTTP Method not supported: %1', APIMethod);
        END;

        IF NOT HttpResponseMessage.IsSuccessStatusCode THEN
            Error('API Response was not successful. URL: %1, Method: %2, Response: %3',
                  APIURL, APIMethod, HttpResponseMessage.Content.ReadAs(ResponseText))
        ELSE
            HttpResponseMessage.Content.ReadAs(ResponseText);

        EXIT(ResponseText);
    end;


    procedure TestConnection()
    var
        JsonPath: Text[50];
        CustomerSetup: Record "API Customer List";
    begin
        CustomerSetup.Get();
        GetCustomerSetup();
        ResponseText := TestAPIConnection(GetAPI('Value.json'), 'GET', JsonText);
        JsonBuffer.ReadFromText(ResponseText);
        JsonBuffer.RESET;
        JsonBuffer.SETFILTER("Token type", '<>%1', JsonBuffer."Token type"::"Property Name");
        IF JsonBuffer.FINDSET THEN
            REPEAT
                CASE JsonBuffer.Path OF
                    JsonPath + 'No.':
                        Evaluate(CustomerSetup."No.", JsonBuffer.Value);
                end;
            UNTIL JsonBuffer.NEXT = 0;
        CustomerSetup.Modify();
    end;

    procedure TestAPIConnection(APIURL: Text; APIMethod: Code[10]; JsonBody: Text): Text
    var
        HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
        ResponseText: Text;
    begin
        ClearHttp();
        CustomerSetup.Get();
        HttpClient.DefaultRequestHeaders().Add('Authorization', GetBasicAuthorization());
        HttpClient.DefaultRequestHeaders().Add('X-Shopify-Access-Token', CustomerSetup."Admin API Token");
        HttpContent.WriteFrom(JsonBody);
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');
        CASE APIMethod OF
            'POST':
                HttpClient.Post(APIURL, HttpContent, HttpResponseMessage);
            'GET':
                HttpClient.Get(APIURL, HttpResponseMessage);
            'PUT':
                HttpClient.Put(APIURL, HttpContent, HttpResponseMessage);
        END;
        IF NOT HttpResponseMessage.IsSuccessStatusCode THEN
            Error('API Response was not successfull, Please check your API key, API password')
        else
            Message('Xtricate Shopify Connector\\Connection to shopify is established!');
        //Message(APIURL);

        HttpResponseMessage.Content.ReadAs(ResponseText);
        EXIT(ResponseText);
        Message(ResponseText);
    end;

    local procedure GetBasicAuthorization(): Text
    var
        Base64Convert: Codeunit "Base64 Convert";
        AuthString: Text[200];
    begin
        GetCustomerSetup();
        AuthString := STRSUBSTNO('%1:%2', CustomerSetup."API Key", CustomerSetup."API Password");
        AuthString := Base64Convert.ToBase64(AuthString);
        EXIT(STRSUBSTNO('Basic %1', AuthString));
    end;


    procedure GetAPI(APIType: Text[100]): Text[250]
    var
        constAPIURL: Label 'https://jsonplaceholder.typicode.com/users';
    begin
        GetCustomerSetup();
        EXIT(STRSUBSTNO(constAPIURL, CustomerSetup."API Key", CustomerSetup."API Password", APIType));
    end;

    local procedure GetCustomerSetup()
    begin
        IF CustomerSetup."API Key" = '' THEN begin
            CustomerSetup.GET;
            CustomerSetup.TESTFIELD("API Key");
            CustomerSetup.TESTFIELD("API Password");
        end;
    end;


    local procedure CopyJsonBuffer(JsonBuffer: Record "JSON Buffer")
    var
        JsonBuffer2: Record "JSON Buffer";
    BEGIN
        JsonBuffer.RESET;
        JsonBuffer2.RESET;
        JsonBuffer2.DELETEALL;
        IF JsonBuffer.FINDSET THEN
            REPEAT
                JsonBuffer2 := JsonBuffer;
                JsonBuffer2.INSERT;
            UNTIL JsonBuffer.NEXT = 0;
    END;

    local procedure ClearHttp()
    begin
        HttpClient.Clear();
        Clear(HttpClient);
        HttpContent.Clear();
        Clear(HttpContent);
        HttpHeaders.Clear();
        Clear(HttpHeaders);
        Clear(HttpResponseMessage);
        Clear(JsonObject);
        JsonBuffer.Reset();
        JsonBuffer.DeleteAll();
    end;

    procedure ImportLocation()
    var
        I: Integer;
    begin
        //created_at_min=2020-08-26 00:00:00
        Clear(ResponseText);
        ResponseText := APIConnection(GetAPI('locations.json'), 'GET', JsonText);
        JsonBuffer.ReadFromText(ResponseText);
        FOR I := 0 TO 50 DO BEGIN
            JsonBuffer.Reset();
            JsonBuffer.SETFILTER(Path, '%1', 'locations[' + FORMAT(I) + ']*');
            JsonBuffer.SETFILTER("Token type", '<>%1', JsonBuffer."Token type"::"Property Name");
            IF NOT JsonBuffer.FINDSET THEN EXIT;
        END;
    end;
}
