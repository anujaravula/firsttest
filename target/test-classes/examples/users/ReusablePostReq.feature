Feature: Resuable feature check

  Background:
    * url 'https://api.restful-api.dev'
    * def createPost = call read('postReq.feature')
    * def postId = createPost.response.id

  Scenario: verify created post
    And path 'objects', postId
    When method get
    Then status 200
    And match response.name == 'Mytest'
