Feature: Delete user

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def username = 'juan123'

  Scenario: Delete user by username
    Given path '/user', username
    When method delete
    Then status 200
    And match response.code == 200
