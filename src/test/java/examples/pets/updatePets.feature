Feature: Update new pets

  Background:
    * url baseUrl
    * path 'pets'

  Scenario: Update a pet
    Given request { "name": "Bingo4", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And request { "name": "Bingo8Update", "type": "Perro", "age": 6}
    And method PUT
    Then status 200
    * match $.data.name == 'Bingo8Update'
    * match $.data.type == 'Perro'

  Scenario: Patch a pet
    Given request { "name": "Bingo4", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And request { "name": "Bingo7Patch", "age": 2}
    And method PATCH
    Then status 200
    * match $.data.name == 'Bingo7Patch'