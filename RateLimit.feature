Feature: Rate limit and stress testing

  Scenario: Rapid GET requests
    Given the JSONPlaceholder API is available
    When I send multiple GET requests to "/posts" in a short time
    Then all responses should have status code 200
    And no rate limit error should occur

  Scenario: Rapid POST requests
    Given the JSONPlaceholder API is available
    When I send multiple POST requests to "/posts" in a short time
    Then all responses should have status code 201
    And the API should handle rapid requests successfully
