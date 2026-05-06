Feature: Create new pets

  Background:
    * url baseUrl
    * path 'pets'

  @create_successful_pet
  Scenario: Create a new dog
    Given request { "name": "Bingo4", "type": "Perro", "age": 1}
    When method POST
    Then status 201
    And match response == {"status": "success","message": "Pet created","data": {"id": #number,"name": "Bingo4","type": "Perro","age": 1}}
    And match $.message contains 'created'
    * def petId = $.data.id