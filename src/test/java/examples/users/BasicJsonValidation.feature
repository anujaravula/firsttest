Feature: Basic Json Validation

   Scenario: Match response fields
     Given url 'https://jsonplaceholder.typicode.com'
     And path 'users', 1
     When method get
     Then status 200

     And match response.id == 1
     And match response.name == 'Leanne Graham'
     #entire response validation
     And match response contains { id: 1, name: 'Leanne Graham' }
     #use assert only for numeric comparisions

  Scenario: Schema validation
  Given url 'https://jsonplaceholder.typicode.com'
    And path 'users', 1
    When method get
    Then status 200
    And match response ==
    """
    {
      id: '#number',
      name: '#string',
      username: '#string',
      email: '#regex .+@.+',
      phone: '#string',
      website: '#string',
      address: '#object',
      company: '#object'
    }
    """

    Scenario: Array Validation
      Given url 'https://jsonplaceholder.typicode.com'
      And path 'users'
      When method get
      Then status 200
      And assert response.length == 10
      And match response == '#[10]'
      And match each response contains { id: '#number', name: '#string' }



  Scenario: Validate based on content conditional validation
    Given url 'https://jsonplaceholder.typicode.com'
    And path 'users', 1
    When method get
    Then status 200
    * def hasCompany = response.company != null
    * if (hasCompany) karate.match('response.company', { name: '#string', catchPhrase: '#string', bs: '#string' })