@Regression @DeleteProject
Feature: delete project

  Background:
    Given header Content-Type = application/json

    @DeteteProject200
    Scenario: delete project
      And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
      And call updateArchivedProject.feature@UpdateArchived
      And base url https://api.clockify.me/api
      And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}
      When execute method DELETE
      Then the status code should be 200

  @DeleteProject400
  Scenario: Delete Project Bad Request
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call updateArchivedProject.feature@UpdateArchived
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/pepepeepeppeeppeppe
    When execute method DELETE
    Then the status code should be 400

  @DeleteProject401
  Scenario: Delete Project Unauthorized
    And header x-api-key = clave73642api73426cualquiera
    And call updateArchivedProject.feature@UpdateArchived
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}
    When execute method DELETE
    Then the status code should be 401

  @DeleteProject404
  Scenario: Delete Project Not Found
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call updateArchivedProject.feature@UpdateArchived
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projectssssssss/653568cff2df345645erb
    When execute method DELETE
    Then the status code should be 404