Feature: Iniciar sesion
  El usuario inicia sesion

  Scenario: Iniciar sesion con credenciales validas
    Given el usuario ingresa a la pagina de inicio de sesion
    When el usuario ingresa su nombre de usuario y contraseña
    Then el usuario deberia ser redirigido a la pagina de inicio

# Scenario: Iniciar sesion con credenciales invalidas
#     Given el usuario ingresa a la pagina de inicio de sesion
#     When el usuario ingresa un nombre de usuario valido
#     And el usuario ingresa una contraseña invalida
#     And el usuario hace clic en el boton de iniciar sesion
#     Then el usuario deberia ver un mensaje de error indicando que las credenciales son incorrectas