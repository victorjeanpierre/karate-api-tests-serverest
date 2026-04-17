Feature: Actualizar usuario (happy path)

  Background:
    * url baseUrl
    # Se añaden paréntesis () al final para que helpers.generarEmail sea reconocido
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: Actualizar usuario exitosamente
    # 1. Crear usuario inicial
    * def email = helpers.generarEmail('update_')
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

    # 2. Actualizar el usuario creado
    * def newEmail = helpers.generarEmail('usuarioactualizado_')
    Given path 'usuarios', userId
    And request
    """
    {
      "nome": "Usuario Actualizado",
      "email": "#(newEmail)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method PUT
    Then status 200
    And match response == { "message": "Registro alterado com sucesso" }
