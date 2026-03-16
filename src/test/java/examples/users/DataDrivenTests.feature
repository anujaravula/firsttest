Feature:Data Driven Tests

  Scenario Outline:To verify the user emails
    Given url 'https://jsonplaceholder.typicode.com'
    And path 'users', <id>
    When method get
    Then status 200
    And match response.email == '<email>'
    And match response.address.street == '<street>'

    Examples:
    |id|email|street|
    |1 |Sincere@april.biz|Kulas Light|
    |2 |Shanna@melissa.tv |Victor Plains|
