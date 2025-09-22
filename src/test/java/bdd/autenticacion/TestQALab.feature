Feature: Autenticacion y consulta de cursos en TestQALab

  Background:
  * url baseUrl

  @TokenProf
  Scenario: Obtener token del Profesor
    Given path 'login/token.php'
    And param username = 'pf40001'
    And param password = 'Password1!'
    And param service = 'moodle_mobile_app'
    When method get
    Then status 200
    And def tokenProfe = response.token
    And print "Token del profesor:", response.token

  @TokenEstu
  Scenario: Obtener token del Estudiante
    Given path 'login/token.php'
    And param username = 'st30001'
    And param password = 'Password2!'
    And param service = 'moodle_mobile_app'
    When method get
    Then status 200
    And def tokenEstudiant = response.token
    And print " Token del estudiante:", response.token

  Scenario Outline: Consultar cursos con token del Profesor
    * call read('classpath:bdd/autenticacion/TestQALab.feature@TokenProf')
    Given path 'webservice/rest/server.php'
    And param wstoken = tokenProfe
    And param wsfunction = 'core_enrol_get_users_courses'
    And param moodlewsrestformat = 'json'
    And param userid = <id>
    And param returnusercount = '1'
    When method post
    Then status 200
    And match <id> == "#number"
    And match response == '#notnull'
    And print response
    Examples:
      |id   |
      |5    |
      |666  |
      |'asd'|

  Scenario Outline: Consultar cursos con token del Estudiante
    * call read('classpath:bdd/autenticacion/TestQALab.feature@TokenEstu')
    Given path 'webservice/rest/server.php'
    And param wstoken = tokenEstudiant
    And param wsfunction = 'core_enrol_get_users_courses'
    And param moodlewsrestformat = 'json'
    And param userid = <id>
    And param returnusercount = '1'
    When method post
    Then status 200
    And match <id> == "#number"
    And match response == '#notnull'
    And print response

    Examples:
      |id   |
      |5    |
      |999  |
      |'abc'|

