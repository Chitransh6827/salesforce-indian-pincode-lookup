public class postalCodeJson 
{
    public List<string> places {get;set;}
    public string pincode {set;get;}
    public void GetPostalCode()
    {
        places = new List<string>();
        string endpoint = 'https://api.postalpincode.in/pincode/'+pincode;
        Http p = new Http();
        HttpRequest  request = new HttpRequest();
        request.setEndPoint(endpoint);
        request.setMethod('GET');
        
        HttpResponse response = p.send(request);
        //Deserializing JSON data
        String body = response.getBody();
        System.JSONParser jp = JSON.createParser(body);
        while(jp.nextToken() !=null)
        {
            if(jp.getText() == 'Name')
            {
                jp.nextToken();
                places.add(jp.getText());
            }
        }
    }
}
