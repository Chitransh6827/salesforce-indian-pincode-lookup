@IsTest
private class postalCodeJsonTest {

    // Mock class to simulate the India Post API response
    private class PostalCodeMock implements HttpCalloutMock {
        private String mockBody;
        private Integer statusCode;

        public PostalCodeMock(String mockBody, Integer statusCode) {
            this.mockBody = mockBody;
            this.statusCode = statusCode;
        }

        public HttpResponse respond(HttpRequest req) {
            HttpResponse res = new HttpResponse();
            res.setHeader('Content-Type', 'application/json');
            res.setBody(mockBody);
            res.setStatusCode(statusCode);
            return res;
        }
    }

    @IsTest
    static void testGetPostalCode_Success() {
        String sampleJson = '[{"Message":"Number of pincode(s) found:2","Status":"Success","PostOffice":[' +
                            '{"Name":"GPO Lucknow","District":"Lucknow","State":"Uttar Pradesh"},' +
                            '{"Name":"Hazratganj","District":"Lucknow","State":"Uttar Pradesh"}' +
                            ']}]';

        Test.setMock(HttpCalloutMock.class, new PostalCodeMock(sampleJson, 200));

        postalCodeJson controller = new postalCodeJson();
        controller.pincode = '226001';

        Test.startTest();
        controller.GetPostalCode();
        Test.stopTest();

        Assert.areEqual(2, controller.places.size(), 'Should return 2 post office names');
        Assert.areEqual('GPO Lucknow', controller.places[0], 'First place should match mock data');
        Assert.areEqual('Hazratganj', controller.places[1], 'Second place should match mock data');
    }

    @IsTest
    static void testGetPostalCode_NoRecordsFound() {
        String emptyJson = '[{"Message":"No records found","Status":"Error","PostOffice":null}]';

        Test.setMock(HttpCalloutMock.class, new PostalCodeMock(emptyJson, 200));

        postalCodeJson controller = new postalCodeJson();
        controller.pincode = '000000';

        Test.startTest();
        controller.GetPostalCode();
        Test.stopTest();

        Assert.areEqual(0, controller.places.size(), 'Should return an empty list when no post offices match');
    }
}
