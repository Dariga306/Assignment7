Feature: Posts API basic functionality

  Scenario: Get all posts successfully
    Given the JSONPlaceholder API is available
    When I send a GET request to "/posts"
    Then the response status code should be 200
    And the response should contain a list of posts

  Scenario: Get post by valid ID
    Given the JSONPlaceholder API is available
    When I send a GET request to "/posts/1"
    Then the response status code should be 200
    And the response should contain post with id 1

  Scenario: Create a new post with valid data
    Given the JSONPlaceholder API is available
    And I have a valid post payload
    When I send a POST request to "/posts"
    Then the response status code should be 201
    And a new post should be created

  Scenario: Update an existing post
    Given the JSONPlaceholder API is available
    And a post with id 1 exists
    When I send a PUT request to "/posts/1"
    Then the response status code should be 200
    And the post should be updated

  Scenario: Delete an existing post
    Given the JSONPlaceholder API is available
    And a post with id 1 exists
    When I send a DELETE request to "/posts/1"
    Then the response status code should be 200
