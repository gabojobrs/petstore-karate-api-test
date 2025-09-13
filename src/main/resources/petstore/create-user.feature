Feature: Create a new user in PetStore

  Background:
    * url 'https://petstore.swagger.io/v2'

  Scenario: Create user
    * def user =
    """
    {
      "id": 1001,
      "username": "juan123",
      "firstName": "Juan",
      "lastName": "Perez",
      "email": "juan@example.com",
      "password": "password123",
      "phone": "1234567890",
      "userStatus": 1
    }
    """

    Given path '/user'
    And request user
    When method post
    Then status 200
    And match response == { code: 200, type: '#string', message: '#string' }
