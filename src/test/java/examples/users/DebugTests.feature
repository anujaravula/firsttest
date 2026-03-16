Feature: Detailed request/response logging

  Scenario: Analyze HTTP traffic
    * configure logPrettyRequest = true
    * configure logPrettyResponse = true
    * print 'Environment:', karate.env
    * def baseUrl = 'https://jsonplaceholder.typicode.com'
    * def userData = { name: 'Alice', email: 'alice@example.com' }
    * print 'Sending data:\n', karate.pretty(userData)

    Given url baseUrl
    And path 'users'
    And request userData
    * print 'Full URL:', baseUrl + '/users'

    When method post
    * print 'Response time:', responseTime, 'ms'

    Then status 201
    * print 'Created user:\n', karate.pretty(response)
