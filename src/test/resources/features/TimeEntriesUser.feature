@Regression @TimeEntries
Feature: Get time entries for a user on workspace

  Background:
    Given header Content-Type = application/json
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw

  @getTimeEntries200
  Scenario: get time entries for user
    And call UserInfo.feature@getUserInfo200
    And call Projects.feature@GetProject200
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/user/{{userId}}/time-entries
    And param project = {{projectId}}
    When execute method GET
    Then the status code should be 200
    * define timeEntryId = $.[0].id

  @createTimeEntry200 @Smoke
  Scenario: create time entry for project
    And call Projects.feature@GetProject200
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/time-entries
    And setear el valor {{projectId}} de las clave projectId en el body jsons/bodies/bdy_AddTimeEntry.json
    When execute method POST
    Then the status code should be 201
    And guardo del resultado JSON el atributo id en la variable timeEntryId
    And response should be $.description = "Trabajo de apis automatizado01"

  @updateTimeEntry200 @Smoke
  Scenario: update time entry
    And call TimeEntriesUser.feature@getTimeEntries200
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/time-entries/{{timeEntryId}}
    And set value "Nuevaa descripcion de la tarea registrada xd" of key description in body jsons/bodies/bdy_UpdateTimeEntry.json
    And set value "2025-01-01T10:00:00Z" of key start in body jsons/bodies/bdy_UpdateTimeEntry.json
    And set value "2025-01-01T14:00:00Z" of key end in body jsons/bodies/bdy_UpdateTimeEntry.json
    When execute method PUT
    Then the status code should be 200
    And response should be $.description = "Nuevaa descripcion de la tarea registrada xd"
    And response should be $.timeInterval.start = "2025-01-01T10:00:00Z"
    And response should be $.timeInterval.end = "2025-01-01T14:00:00Z"


  @deleteTimeEntry204
  Scenario: Delete time entry
    And call TimeEntriesUser.feature@createTimeEntry200
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/time-entries/{{timeEntryId}}
    When execute method DELETE
    Then the status code should be 204

  @getDeleteTimeEntries400
  Scenario: get deleted time entry
    And call TimeEntriesUser.feature@deleteTimeEntry204
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/time-entries/{{timeEntryId}}
    When execute method GET
    Then the status code should be 400
    * print response
    And response should be message contains "Entrada de tiempo no pertenece a Espacio de trabajo"
