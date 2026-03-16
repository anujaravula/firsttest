Feature: Debug Authentication

  Scenario: Debug login flow
    * def baseUrl = 'https://jsonplaceholder.typicode.com'

  # Step 1: Request auth token (simulated)
    * print 'Step 1: Request auth token'
    Given url baseUrl
    And path 'posts'
    And request { username: 'alice', password: 'secret' }
    When method post
    * print 'Login status:', responseStatus

  # Simulate token creation for demonstration
    * def token = 'fake-jwt-token-12345'
    * print 'Token received:', token

  # Step 2: Use token for authorized request
    * print 'Step 2: Use token for API call'
    Given url baseUrl
    And path 'users', 1
    And header Authorization = 'Bearer ' + token
    When method get
    * print 'Authenticated request status:', responseStatus
    Then status 200
    * match [200,201,204] contains responseStatus

  Scenario: Troubleshoot path expressions
    * def response = { data: { users: [{ id: 1, name: 'Alice' }, { id: 2, name: 'Bob' }] } }

  # Debug step by step
    * print 'Full response:', karate.pretty(response)
    * print 'Data level:', response.data
    * print 'Users array:', response.data.users
    * print 'First user:', response.data.users[0]

  # Test JSON path
    * def result = karate.jsonPath(response, '$.data.users[?(@.id==1)]')
    * print 'JSON path result:', result
    * match result[0].name == 'Alice'

    Scenario: Understanding Karate match expression
      * def response = { id: 1, name: 'Alice' }

      * def result = karate.match(response, {id: 1, name: 'Alice'})
      * print result
      * def message = result.pass ? 'Match success' : 'Match Fail'
      * print message

      # Schema matching
      * def result1 = karate.match(response, { id: '#number', name: '#string' })

      # Size/length
      * def array = [1, 2, 3, 4, 5]
      * print 'Array length:', array.length

  Scenario: Read response headers
    Given url 'https://httpbin.org'
    And path 'get'
    When method get
    Then status 200
    * def contentType = responseHeaders['Content-Type'][0]
    * match contentType contains 'application/json'
    * match karate.response.header('content-type') contains 'application/json'
    And match header Content-Type contains 'json'

  Scenario: Extract and validate cookies
    Given url 'https://httpbin.org'
    And path 'cookies', 'set', 'sessionid', 'abc123'
    When method get
    Then status 200
    * match responseCookies contains { sessionid: '#notnull' }
    * def sessionValue = responseCookies.sessionid.value
    * match sessionValue == 'abc123'


