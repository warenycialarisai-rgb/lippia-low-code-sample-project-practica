@Regression @User
Feature: get users info

  Background:
    Given header Content-Type = application/json
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw

  @getUserInfo200
  Scenario: get user info
    And base url https://api.clockify.me/api
    And endpoint /v1/user
    When execute method GET
    Then the status code should be 200
    * define userId = $.id

