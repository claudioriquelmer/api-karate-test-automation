Feature: Update new pets

  Background:
    * url baseUrl
    * path 'pets'

  Scenario: Delete a pet
    Given request { "name": "Bingo2", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And method DELETE
    Then status 204