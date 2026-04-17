Feature: Crear usuario (casos negativos)

  Background:
    * url baseUrl
    # Se añaden paréntesis () al final para inicializar el objeto helpers
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: No se puede registrar un usuario con email duplicado
    * def email = helpers.generarEmail('duplicado_')

    # 1. Crear el primer usuario
    Given path 'usuarios'
    And request
    """
    {
      "nome": "Usuario QA",
      "email": "#(email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 201

    # 2. Intentar registrar el mismo email nuevamente
    Given path 'usuarios'
    And request
    """
    {
      "nome": "Usuario QA",
      "email": "#(email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 400
    And match response == { "message": "Este email já está sendo usado" }
