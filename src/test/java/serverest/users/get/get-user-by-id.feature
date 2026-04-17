Feature: Obtener usuario por ID (happy path)

  Background:
    * url baseUrl
    # Se añaden paréntesis () para ejecutar la función del archivo y obtener el objeto
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: Buscar usuario por ID
    # Usamos el helper para generar un email único
    * def email = helpers.generarEmail('getid_')

    # 1. Crear el usuario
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
    * def userId = response._id

    # 2. Consultar el usuario creado
    Given path 'usuarios', userId
    When method GET
    Then status 200
    And match response ==
    """
    {
      "_id": "#string",
      "nome": "#string",
      "email": "#string",
      "password": "#string",
      "administrador": "#string"
    }
    """
    And match response._id == userId
    And match response.email == email
