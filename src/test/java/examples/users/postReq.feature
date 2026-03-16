Feature: Create a demo post

  Scenario: create a post
    Given url 'https://api.restful-api.dev/objects'
    And request
    """
    {
    "name" : "Mytest",
    "data" : {
    "type" : "blog-post",
    "createdBy" : "me"
              }
    }
    """
    When method post
    Then status 200
    And match response.name == 'Mytest'
    And match response.id == '#string'
