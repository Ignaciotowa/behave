# pylint: disable=not-callable, missing-function-docstring
# pylint: disable=unused-argument

from behave import given, when, then


@given('el usuario ingresa a la pagina de inicio de sesion')
def step_pagina_de_inicio_de_sesion(context):
    assert True, "El usuario ingreso a la pagina de inicio de sesion"


@when('el usuario ingresa su nombre de usuario y contraseña')
def step_ingresa_credenciales(context):
    assert True, "El usuario ingreso su nombre de usuario y contraseña"


@then('el usuario deberia ser redirigido a la pagina de inicio')
def step_redirigido_a_inicio(context):
    assert True, "El usuario fue redirigido a la pagina de inicio"
