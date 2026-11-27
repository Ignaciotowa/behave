# pylint: disable=not-callable, missing-function-docstring
# pylint: disable=unused-argument

from behave import given, when, then


@given('ingresa el primer numero "{numero1}"')
def step_numero1(context, numero1):
    context.numero1 = int(numero1)


@given('ingresa el segundo numero "{numero2}"')
def step_numero2(context, numero2):
    context.numero2 = int(numero2)


@when('presiona el boton de suma')
def step_suma(context):
    context.resultado = context.numero1 + context.numero2


@then('el resultado de la suma es: "{resultado}"')
def step_resultado(context, resultado):
    assert context.resultado == int(resultado)
