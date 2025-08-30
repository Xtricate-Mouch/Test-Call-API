namespace XKHMouchAPI.XKHMouchAPI;

page 50351 "Call User API"
{
    ApplicationArea = All;
    Caption = 'Call User API';
    PageType = List;
    SourceTable = UsersAPI;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Id; Rec.Id)
                {
                    ToolTip = 'Specifies the value of the Id field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field(Phone; Rec.Phone)
                {
                    ToolTip = 'Specifies the value of the Phone field.', Comment = '%';
                }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the value of the Active field.', Comment = '%';
                }
                field("Business Statement"; Rec."Business Statement")
                {
                    ToolTip = 'Specifies the value of the Company Business Statement field.', Comment = '%';
                }
                field("Catch Phrase"; Rec."Catch Phrase")
                {
                    ToolTip = 'Specifies the value of the Company Catch Phrase field.', Comment = '%';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.', Comment = '%';
                }
                field("Company Name"; Rec."Company Name")
                {
                    ToolTip = 'Specifies the value of the Company Name field.', Comment = '%';
                }
                field(Email; Rec.Email)
                {
                    ToolTip = 'Specifies the value of the Email field.', Comment = '%';
                }
                field("Geo Lat"; Rec."Geo Lat")
                {
                    ToolTip = 'Specifies the value of the Geo Latitude field.', Comment = '%';
                }
                field("Geo Lng"; Rec."Geo Lng")
                {
                    ToolTip = 'Specifies the value of the Geo Longitude field.', Comment = '%';
                }
                field(Street; Rec.Street)
                {
                    ToolTip = 'Specifies the value of the Street field.', Comment = '%';
                }
                field(Suite; Rec.Suite)
                {
                    ToolTip = 'Specifies the value of the Suite field.', Comment = '%';
                }
                field(Username; Rec.Username)
                {
                    ToolTip = 'Specifies the value of the Username field.', Comment = '%';
                }
                field(Website; Rec.Website)
                {
                    ToolTip = 'Specifies the value of the Website field.', Comment = '%';
                }
                field(Zipcode; Rec.Zipcode)
                {
                    ToolTip = 'Specifies the value of the Zipcode field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Call User API")
            {
                Caption = 'Call User API';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                Image = AddAction;
                trigger OnAction();
                var
                    Http_Client: HttpClient;
                    Http_Message: HttpResponseMessage;
                    Response: Text;
                begin
                    Http_Client.Get('https://jsonplaceholder.typicode.com/users', Http_Message);
                    Http_Message.Content.ReadAs(Response);
                    ReadResponseMessage(Response);
                end;
            }
        }
    }
    local procedure ReadResponseMessage(Response: Text)
    var
        json_Array: JsonArray; // empty array []
        Json_Obj: JsonObject; //empty json object {}
        Json_Value: JsonValue;
        i: Integer;
        RecUsers: Record UsersAPI;
        UserId: Integer;
        Json_Token: JsonToken;
        valueJson_Token: JsonToken;
    begin

        RecUsers.Reset();
        if RecUsers.FindLast() then
            UserId := RecUsers.Id + 1
        else
            UserId := 1;
        // Read the JsonToken in Response avaiable

        if Json_Token.ReadFrom(Response) then begin
            // check the response is an array
            if Json_Token.IsArray then begin
                // convert Json token to json_Array
                json_Array := Json_Token.AsArray();
                // Read the Json Array
                for i := 0 to json_Array.Count - 1 do begin
                    // Get the first Record from the array result is an array object
                    json_Array.Get(i, Json_Token);
                    if Json_Token.IsObject then begin
                        // convert json token to jsonobject to read actual value
                        Json_Obj := Json_Token.AsObject();

                        RecUsers.Reset();
                        RecUsers.Init();
                        RecUsers.Id := UserId;

                        //Read Json Value base on key
                        if Json_Obj.Get('id', valueJson_Token) then begin

                            if valueJson_Token.IsValue then begin
                                // Message(valueJson_Token.AsValue().AsText());
                                RecUsers."Web ID" := valueJson_Token.AsValue().AsInteger();
                            end;
                        end;
                        if GetResultJsonValue(Json_Obj, 'name', Json_Value) then
                            // Message(Json_Value.AsText());
                            RecUsers.Name := Json_Value.AsText();
                        if GetResultJsonValue(Json_Obj, 'phone', Json_Value) then
                            // Message(Json_Value.AsText());
                            RecUsers.Phone := Json_Value.AsText();
                        if GetResultJsonValue(Json_Obj, 'email', Json_Value) then
                            // Message(Json_Value.AsText());
                            RecUsers.Email := Json_Value.AsText();
                        if GetResultJsonValue(Json_Obj, 'website', Json_Value) then
                            // Message(Json_Value.AsText());
                            RecUsers.Website := Json_Value.AsText();

                        // Read level 2 json 
                        if Json_Obj.Get('Address', Json_Token) then begin
                            if Json_Token.IsObject then begin
                                // Convert Json token to json Object
                                Json_Obj := Json_Token.AsObject();
                                if GetResultJsonValue(Json_Obj, 'city', Json_Value) then
                                    RecUsers.City := Json_Value.AsText();
                                // Read level 2 json 
                                if Json_Obj.Get('geo', Json_Token) then begin
                                    if Json_Token.IsObject then begin
                                        // Convert Json token to json Object
                                        Json_Obj := Json_Token.AsObject();
                                        if GetResultJsonValue(Json_Obj, 'lat', Json_Value) then
                                            RecUsers."Geo Lat" := Json_Value.AsText();
                                        if GetResultJsonValue(Json_Obj, 'lng', Json_Value) then
                                            RecUsers."Geo Lng" := Json_Value.AsText();
                                    end;
                                end;
                            end;
                        end;
                        RecUsers.Active := true;
                        RecUsers.Insert();
                        UserId += 1;
                    end;
                end;
            end;
        end;
    end;

    local procedure GetResultJsonValue(jObj: JsonObject; KeyName: Text; var Jvalue: JsonValue): Boolean

    var
        json_Token: JsonToken;

    begin
        if not jObj.Get(KeyName, json_Token) then exit;
        Jvalue := json_Token.AsValue();
        exit(true);
    end;
}
