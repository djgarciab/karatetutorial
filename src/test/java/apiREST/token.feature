@token
  Feature: getToken

    @getToken
    Scenario: obtener token para consumir
      * configure connectionTimeout = 12000
      * configure readTimeout = 12000
      * url 'https://seguridad.test.uat.cl'
      * header 'Content-Type' = 'application/x-www-form-urlencoded'
      * form field grand_type = 'password'
      * form field client_id = 'ID'
      * form field client_secret = 'secret'
      * form field username = 'user'
      * form field password = 'password'
      * method POST
      * status 200
      * math responseType == 'json'


