Feature: Update user's name and email

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def username = 'juan123'

  Scenario: Update user
    * def updatedUser =
    """
    {
      "id": 1001,
      "username": "juan123",
      "firstName": "Juan Carlos",
      "lastName": "Perez",
      "email": "juancarlos@example.com",
      "password": "password123",
      "phone": "1234567890",
      "userStatus": 1
    }
    """

    Given path '/user', username
    And request updatedUser
    When method put
    Then status 200
    And match response.code == 200
