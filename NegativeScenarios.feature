Feature: Negative scenarios for Posts API

  Scenario: Access invalid endpoint
    Given the JSONPlaceholder API is available
    When I send a GET request to "/postss"
    Then the response status code should be 404

  Scenario: Get non-existing post
    Given the JSONPlaceholder API is available
    When I send a GET request to "/posts/9999"
    Then the response status code should be 404
    And the response body should be empty

  Scenario: Create post without request body
    Given the JSONPlaceholder API is available
    When I send a POST request to "/posts" without body
    Then the response status code should be 201
    And the API creates a post without request validation

  Scenario: Create post with invalid data types
    Given the JSONPlaceholder API is available
    And I have an invalid post payload
    When I send a POST request to "/posts"
    Then the response status code should be 201
    And the response is returned without data type validation
