Feature: Different Headers

  Background:
    * url 'https://httpbin.org'
    * def token = 'dummy-token-xyz789'
    * header Authorization = 'Bearer ' + token
    * header X-API-Key = 'dummy-api-key-122'
    * header User-Agent = 'karate/1.5.0'


  Scenario: Validate all headers
    Given path 'headers'
    When method get
    Then status 200
    And match response.headers['X-Api-Key'] == 'dummy-api-key-122'
    And match response.headers['Authorization'] == 'Bearer dummy-token-xyz789'
