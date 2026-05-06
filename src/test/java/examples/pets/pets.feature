Feature: Create new pets

  Background:
    * url baseUrl
    * path 'pets'

  Scenario: Create a new dog
    Given request { "name": "Bingo4", "type": "Perro", "age": 1}
    When method POST
    Then status 201
    And match response == {"status": "success","message": "Pet created","data": {"id": #number,"name": "Bingo4","type": "Perro","age": 1}}
    And match $.message contains 'created'

  Scenario: Search a new pet
    Given request { "name": "Bingo4", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And method GET
    Then status 200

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

  Scenario: Delete a pet
    Given request { "name": "Bingo2", "type": "Perro", "age": 1}
    And method POST
    And status 201
    * def petId = $.data.id
    When url 'http://localhost:3000/pets/' + petId
    And method DELETE
    Then status 204

  Scenario Outline: Create a new pet
    Given request { "name": "#(name)", "type": "#(type)", "age": #(parseInt(age))}
    When method POST
    Then status 201
    #And match response == {"status": "success","message": "Pet created","data": {"id": #number,"name": "Bingo4","type": "Perro","age": 1}}
    And match $.message contains 'created'

    Examples:
      | name   | type  | age |
      | Bluey  | Perro | 5   |
      | Bingo5 | Perro | 7   |
      | Boy    | Loro  | 1   |

  Scenario Outline: Create a new pet with <description>
    Given request { "name": "<name>", "type": "<type>", "age": <age>}
    When method POST
    Then status <expectedStatus>
    And match $.message contains '<expectedMessage>'

    Examples:
      | name                     | type  | age | description        | expectedStatus | expectedMessage |
      | Blueyajslaksjdkasjbdakjb | Perro | 5   | long name          | 201            | Pet created     |
      | Bingo5 !!!               | Perro | 7   | invalid characters | 201            | Pet created     |

  Scenario: Create a new dog reading an external file
    * def createANewPetRequest = read('classpath:requests/createANewPet.json')
    * def successfulPetCreationResponse = read('classpath:responses/successfulPetCreationResponse.json')

    Given request createANewPetRequest
    When method POST
    Then status 201
    And match $.message contains 'Pet created'
    And match response == successfulPetCreationResponse

  Scenario: Create a new dog reading an external file as temaplate
    * def name = 'Testing'
    * def type = 'Dog'
    * def age = 5

    * def createANewPetRequest = read('classpath:requests/createANewPetTemplate.json')
    * def successfulPetCreationResponse = read('classpath:responses/successfulPetCreationResponse.json')

    * print createANewPetRequest

    Given request createANewPetRequest
    When method POST
    Then status 201
    And match $.message contains 'Pet created'
    And match response == successfulPetCreationResponse