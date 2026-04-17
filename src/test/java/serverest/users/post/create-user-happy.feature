Feature: Crear usuario (happy path)

  Background:
    * url baseUrl
    # Se añaden paréntesis () al final para inicializar las funciones del helper
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: Crear un nuevo usuario exitosamente
    * def email = helpers.generarEmail('usuarioqa_')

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
    # Se eliminó 'createdAt' porque ServeRest no lo devuelve en el JSON
    And match response == { "message": "Cadastro realizado com sucesso", "_id": "#string" }
