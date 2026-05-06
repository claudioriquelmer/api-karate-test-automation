Feature: Create new pets

  Scenario: Create a new dog
    Given url baseUrl
    And print 'La url es : ' , baseUrl
    And path 'pets'
    And request { "name": "Bingo4", "type": "Perro", "age": 1}
    When method POST
    Then status 201
    And match response == {"status": "success","message": "Pet created","data": {"id": #number,"name": "Bingo4","type": "Perro","age": 1}}
    And match $.message contains 'created'

  Scenario: Search a new pet
    Given url 'http://localhost:3000/pets'
    And request { "name": "Bingo4", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And method GET
    Then status 200

  Scenario: Update a pet
    Given url 'http://localhost:3000/pets'
    And request { "name": "Bingo4", "type": "Perro", "age": 1}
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
    Given url 'http://localhost:3000/pets'
    And request { "name": "Bingo4", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And request { "name": "Bingo7Patch", "age": 2}
    And method PATCH
    Then status 200
    * match $.data.name == 'Bingo7Patch'

  Scenario: Delete a pet
    Given url 'http://localhost:3000/pets'
    And request { "name": "Bingo2", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And method DELETE
    Then status 204

  Scenario: Basic authentication
    * def credentials = 'admin:password123'
    * def encoded = Java.type('java.util.Base64').encoder.encodeToString(credentials.getBytes())

    Given url 'http://localhost:3000'
    And path 'protected-basic'
    And header Authorization = 'Basic ' + encoded
    When method GET
    Then status 200

  Scenario: Bearer authentication
    Given url 'http://localhost:3000'
    And path 'login'
    And request {"username": "automation"}
    And method POST
    And status 200
    * def accessToken = $.data.accessToken
    And path 'protected-bearer'
    And header Authorization = 'Bearer ' + accessToken
    When method GET
    Then status 200