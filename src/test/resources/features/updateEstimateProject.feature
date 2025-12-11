@Regression @UpdateEstimateProject
Feature: update project clockify

  Background:
    Given header Content-Type = application/json

  @UpdateEstimate200
  Scenario: Update project estimate
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call addProject.feature@AddProject201
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}/estimate
    And set value "MANUAL" of key type in body jsons/bodies/bdy_updateEstimateProject.json
    When execute method PATCH
    Then the status code should be 200

  @UpdateEstimate400
  Scenario: Estimate Project Bad Request
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call addProject.feature@AddProject201
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/CUALQUIER_IDDDDD/estimate
    And set value "MANUAL" of key type in body jsons/bodies/bdy_updateEstimateProject.json
    When execute method PATCH
    Then the status code should be 400

  @UpdateEstimate401
  Scenario:  Estimate Project Unauthorized
    And header x-api-key = jhsdjwsfweuirhti3w4
    And call addProject.feature@AddProject201
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}/estimateEEE
    And set value "MANUAL" of key type in body jsons/bodies/bdy_updateEstimateProject.json
    When execute method PATCH
    Then the status code should be 401

  @UpdateEstimate404
  Scenario: Estimate Project Not Found
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call addProject.feature@AddProject201
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}/estimateEEEEEEEEEEEEEE
    And set value "MANUAL" of key type in body jsons/bodies/bdy_updateEstimateProject.json
    When execute method PATCH
    Then the status code should be 404
