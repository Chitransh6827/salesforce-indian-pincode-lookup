# Salesforce Indian Pincode Lookup

A Salesforce Apex and Visualforce integration that performs a live HTTP GET callout to the India Post REST API (`api.postalpincode.in`) to retrieve and display post office names for any valid 6-digit Indian Pincode.

## Features
- **REST API Integration:** Makes synchronous HTTP GET callouts from Apex to an external JSON endpoint.
- **JSON Parsing:** Uses Salesforce's `System.JSONParser` to stream and extract `Name` fields from nested JSON responses.
- **Dynamic Visualforce UI:** Uses AJAX partial page refresh (`reRender`) to display results without reloading the entire page.
- **Unit Testing:** Includes an `HttpCalloutMock` test class (`postalCodeJsonTest`) covering both successful multi-record responses and empty/invalid pincode scenarios.

## Repository Structure
```text
├── postalCodeJson.cls          # Apex Controller handling the HTTP callout & JSON parsing
├── postalCodeJsonTest.cls      # Apex unit tests using HttpCalloutMock (100% coverage)
└── PostalCodeLookup.page       # Visualforce UI for user input and results table
