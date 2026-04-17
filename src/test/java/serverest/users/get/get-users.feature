Feature: Obtener todos los usuarios (happy path)

  Background:
    * url baseUrl
    # Se añaden paréntesis () para inicializar correctamente el objeto aunque no se use en este escenario
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: Obtener todos los usuarios
    Given path 'usuarios'
    When method GET
    Then status 200
    # Validamos la estructura principal: un array y un contador numérico
    And match response == { usuarios: '#[]', quantidade: '#number' }

    # Validamos que cada objeto dentro del array tenga los campos requeridos
    And match each response.usuarios ==
    """
    {
      "nome": "#string",
      "email": "#string",
      "password": "#string",
      "administrador": "#string",
      "_id": "#string"
    }
    """
