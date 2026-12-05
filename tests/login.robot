*** Settings ***
Documentation     Testes de login do Sauce Demo
Resource          ../resources/saucedemo.resource
Test Setup        Abrir o site
Test Teardown     Fechar o site
Test Tags         login

*** Test Cases ***
CT01 - Login com usuário válido
    Fazer login válido
    Element Text Should Be    css:.title    Products

CT02 - Login com senha inválida
    Fazer login com    standard_user    senha_errada
    Element Should Contain    css:[data-test="error"]    Username and password do not match

CT03 - Login com usuário bloqueado
    Fazer login com    locked_out_user    secret_sauce
    Element Should Contain    css:[data-test="error"]    Sorry, this user has been locked out

CT04 - Login com campos vazios
    Click Button    id:login-button
    Element Should Contain    css:[data-test="error"]    Username is required
