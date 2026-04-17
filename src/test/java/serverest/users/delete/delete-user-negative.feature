Feature: Eliminar usuario (casos negativos)

  Background:
    * url baseUrl
    * def helpers = read('classpath:serverest/helpers.js')()

  Scenario: No se puede eliminar usuario con carrito
    * def emailCarrito = helpers.generarEmail('concarrito_')
    * def password = 'password123'

    # 1. Crear el usuario
    Given path 'usuarios'
    And request { "nome": "Usuario Carrito", "email": "#(emailCarrito)", "password": "#(password)", "administrador": "true" }
    When method POST
    Then status 201
    * def userIdCarrito = response._id

    # 2. Login para obtener el TOKEN (Necesario para crear carritos)
    Given path 'login'
    And request { "email": "#(emailCarrito)", "password": "#(password)" }
    When method POST
    Then status 200
    * def authToken = response.authorization

    # 3. Crear carrito para el usuario (Usando el Token)
    Given path 'carrinhos'
    And header Authorization = authToken
    And request
    """
    {
      "produtos": [{ "idProduto": "BeeJh5lz3k6kSIzA", "quantidade": 1 }]
    }
    """
    When method POST
    Then status 201

    # 4. Intentar eliminar usuario con carrito
    Given path 'usuarios', userIdCarrito
    When method DELETE
    Then status 400
    # CAMBIO: Usamos 'contains' para ignorar el campo 'idCarrinho' que devuelve la API
    And match response contains { "message": "Não é permitido excluir usuário com carrinho cadastrado" }
