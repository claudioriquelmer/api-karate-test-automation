Feature: Search methods pets


  Scenario: Search a new pet
    * call read('createPets.feature@create_successful_pet')

    Given url 'http://localhost:3000/pets/' + petId
    When method GET
    Then status 200