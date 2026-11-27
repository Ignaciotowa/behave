Feature: Calculadora

    Como usuario requiero realizar operaciones de suma
    para verificar que los calculos sean correctos.

    Scenario Outline: suma dos numeros
        Given ingresa el primer numero "<numero1>"
        And  ingresa el segundo numero "<numero2>"
        When  presiona el boton de suma
        Then el resultado de la suma es: "<resultado>"
        Examples:
            | numero1 | numero2 | resultado |
            | 5       | 3       | 8         |
            | 10      | 15      | 25        |
            | 20      | 30      | 50        |
