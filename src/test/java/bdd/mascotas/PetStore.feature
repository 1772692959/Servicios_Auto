Feature: Probar la API de PetStore


  Scenario: Crear una mascota y validarlo
    Given url 'https://petstore.swagger.io/v2/pet'
    And header ContenType = 'application/json'
    And request
      """
      {
        "id": 0,
        "category": {
          "id": 0,
          "name": "string"
        },
        "name": "Hercules",
        "photoUrls": [
          "string"
        ],
        "tags": [
          {
            "id": 0,
            "name": "string"
          }
        ],
        "status": "available"
      }
      """
      When method post
      Then status 200
      And match response.id == "#number"
      And match response.tags == "#[]"
      And match response.name == "Hercules"
      And match response.status == "available"
      And match response.photoUrls == "#[]"
      And print response