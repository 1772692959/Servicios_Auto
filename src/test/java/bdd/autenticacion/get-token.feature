Feature:Obtener Token

  @TokenProf
  Scenario: Se obtiene el token del Profesor
    Given url 'https://bensg.com/test-qalab/'
    And path 'login/token.php'
    And param username = 'pf40001'
    And param password = 'Password1!'
    And param service = 'moodle_mobile_app'
    When method get
    Then status 200
    And def tokenProfe = response.token
    And print response.token

  @TokenEstu
  Scenario: Se obtiene el token del Estudiante
    Given url 'https://bensg.com/test-qalab/'
    And path 'login/token.php'
    And param username = 'st30001'
    And param password = 'Password2!'
    And param service = 'moodle_mobile_app'
    When method get
    Then status 200
    And def tokenEstudiant = response.token
    And print response.token

  Scenario Outline: Se consulta mediante el token del Profesor
    * call read('classpath:bdd/autenticacion/get-token.feature@TokenProf')
    * print 'token del profesor', tokenProfe
    Given url 'https://bensg.com/test-qalab/'
    And path 'webservice/rest/server.php'
    And param wstoken = tokenProfe
    And param wsfunction = 'core_enrol_get_users_courses'
    And param moodlewsrestformat = 'json'
    And param userid = <id>
    And param returnusercount = '1'
    When method post
    Then status 200
    And print response
    Examples:
      |id |
      |5  |
      |666|
      |   |
      |abc|

  Scenario Outline: Se consulta mediante el token del Profesor
    * call read('classpath:bdd/autenticacion/get-token.feature@TokenEstu')
    * print 'token del profesor', tokenEstudiant
    Given url 'https://bensg.com/test-qalab/'
    And path 'webservice/rest/server.php'
    And param wstoken = tokenEstudiant
    And param wsfunction = 'core_enrol_get_users_courses'
    And param moodlewsrestformat = 'json'
    And param userid = <id>
    And param returnusercount = '1'
    When method post
    Then status 200
    And print response

    Examples:
      |id |
      |5  |
      |999|
      |   |
      |asd|

