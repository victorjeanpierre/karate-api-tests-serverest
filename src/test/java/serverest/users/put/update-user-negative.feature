Feature: Actualizar usuario (casos negativos)

  Background:
    * url baseUrl
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: No se puede actualizar un usuario con un email que ya existe
    # 1. Creamos un usuario primero para ocupar un email
    * def emailExistente = helpers.generarEmail('ocupado_')
    Given path 'usuarios'
    And request { "nome": "Usuario Base", "email": "#(emailExistente)", "password": "123", "administrador": "true" }
    When method POST
    Then status 201
    * def userIdOriginal = response._id

    # 2. Intentamos actualizar OTRO usuario (o uno inexistente) usando ese mismo email
    * def fakeId = '9999999999999999'
    Given path 'usuarios', fakeId
    And request
    """
    {
      "nome": "Usuario Intruso",
      "email": "#(emailExistente)",
      "password": "123",
      "administrador": "true"
    }
    """
    When method PUT
    # Ahora sí devolverá 400 porque el email ya está en uso por el usuario del paso 1
    Then status 400
    And match response == { "message": "Este email já está sendo usado" }
