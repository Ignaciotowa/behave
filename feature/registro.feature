Feature: Registro de usuarios

        Como un nuevo usuario, quiero registrarme en el sistema
        para poder acceder a las funciones personalizadas.

        background:
        Given estoy en la pagina de registro con chrome

    Scenario: Registro de usuario exitoso
        Given estoy en la pagina de registro
        When completo el formulario de registro
        And hago clic en el boton de registro OR presiono enter
        Then se muestra un mensaje de registro exitoso
            | Related                         |
            | el usuario se creo exitosamente |

    @Scenario1 @google
    Scenario Outline: Registro de usuario exitoso
        Given estoy en la pagina de registro
        When completo el formulario de registro con "<Nombre>" y "<Apellido>"
        And hago clic en el boton de registro
        Then se muestra un mensaje de registro exitoso
        Examples:
            | Nombre | Apellido |
            | Juan   | Perez    |
            | Maria  | Lopez    |
            | Carlos | Sanchez  |

    Scenario: Registro de usuario fallido
        Given estoy en la pagina de registro
        When completo el formulario de registro
        And hago clic en el boton de registro OR presiono enter
        Then se muestra un mensaje de registro fallido
            | Related                   |
            | Error:al crear el usuario |

# Scenario: Registro de usuario con correo ya existente
#     Given estoy en la pagina de registro
#     When completo el formulario de registro con un correo ya registrado
#     And hago clic en el boton de registro OR presiono enter
#     Then se muestra un mensaje de error indicando que el correo ya esta en uso

# Scenario: Registro de usuario con contrasena debil
#     Given estoy en la pagina de registro
#     When completo el formulario de registro con una contrasena debil
#     And hago clic en el boton de registro OR presiono enter
#     Then se muestra un mensaje de error indicando que la contrasena es debil

# Scenario: Registro de usuario con campos vacios
#     Given estoy en la pagina de registro
#     When intento enviar el formulario sin completar los campos requeridos
#     And hago clic en el boton de registro OR presiono enter
#     Then se muestra un mensaje de error indicando que los campos son obligatorios