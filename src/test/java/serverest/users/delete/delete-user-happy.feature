Feature: Eliminar usuario (happy path)

  Background:
    * url baseUrl
    # CORRECCIÓN FINAL: Se añaden paréntesis () al final del read para inicializar el objeto
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: Crear y eliminar un usuario sin carritos
    * def email = helpers.generarEmail('usuariodelete_')

    # 1. Crear usuario para tener un ID real que borrar
    Given path 'usuarios'
    And request
    """
    {
      "nome": "Usuario Delete",
      "email": "#(email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 201
    And match response == { "message": "Cadastro realizado com sucesso", "_id": "#string" }
    * def userId = response._id

    # 2. Eliminar el usuario creado
    Given path 'usuarios', userId
    When method DELETE
    Then status 200
    And match response == { "message": "Registro excluído com sucesso" }
