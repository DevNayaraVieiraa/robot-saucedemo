*** Settings ***
Documentation     Testes de carrinho e checkout do Sauce Demo
Resource          ../resources/saucedemo.resource
Test Setup        Run Keywords    Abrir o site    AND    Fazer login válido
Test Teardown     Fechar o site
Test Tags         compra

*** Test Cases ***
CT05 - Adicionar dois produtos ao carrinho
    Adicionar produto ao carrinho    sauce-labs-backpack
    Adicionar produto ao carrinho    sauce-labs-bike-light
    O carrinho deve ter    2

CT06 - Remover produto do carrinho
    Adicionar produto ao carrinho    sauce-labs-backpack
    Click Button    id:remove-sauce-labs-backpack
    Page Should Not Contain Element    css:.shopping_cart_badge

CT07 - Finalizar compra com sucesso
    Adicionar produto ao carrinho    sauce-labs-backpack
    Click Element    css:.shopping_cart_link
    Click Button     id:checkout
    Input Text       id:first-name     Nayara
    Input Text       id:last-name      Vieira
    Input Text       id:postal-code    18000000
    Click Button     id:continue
    Click Button     id:finish
    Element Text Should Be    css:.complete-header    Thank you for your order!

CT08 - Checkout sem preencher dados obrigatórios
    Adicionar produto ao carrinho    sauce-labs-backpack
    Click Element    css:.shopping_cart_link
    Click Button     id:checkout
    Click Button     id:continue
    Element Should Contain    css:[data-test="error"]    First Name is required
