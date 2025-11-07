Feature: Plan de Pruebas en reqres
# * def myHeaders = {'x-api-key': 'reqres-free-v1'}

  Scenario: caso de prueba tipo Get
    Given url 'https://reqres.in/api/users/2'
    When method GET
    And match response.data.first_name == 'Janet'
    And match response.data.last_name == '#string'
    And match response.data.id == '#number'
    And match response.data.id == 2
    Then status 200

    Scenario: caso de prueba tipo Post
      Given url 'https://reqres.in/api/users'
      When header x-api-key = 'reqres-free-v1'
      When request {"name": "Juan","job": "PO"}
      And method POST
      Then status 201



  Scenario: caso de prueba tipo Post 2

    Given url 'https://reqres.in/api/users'
    When header x-api-key = 'reqres-free-v1'
    When request
    """
    {
      "name": "Jacobo",
      "job": "leader"
    }
    """
    And method POST
    Then status 201

    Scenario: caso de prueba tipo DELETE
      Given url 'https://reqres.in/api/users/3'
      When header x-api-key = 'reqres-free-v1'
      When method DELETE
      Then status 204
