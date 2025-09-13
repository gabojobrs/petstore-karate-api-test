Feature: Retrieve the created user

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def username = 'juan123'

  Scenario: Search for user by username
    Given path '/user', username
    When method get
    Then status 200
    And match response.username == username
    And match response.email == 'juan@example.com'
