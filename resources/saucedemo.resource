*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://www.saucedemo.com
${BROWSER}      headlesschrome
${USUARIO}      standard_user
${SENHA}        secret_sauce

*** Keywords ***
Abrir o site
    Open Browser    ${URL}    ${BROWSER}    options=add_argument("--no-sandbox");add_argument("--disable-dev-shm-usage");add_argument("--window-size=1366,768")
    Set Selenium Implicit Wait    5s

Fechar o site
    Capture Page Screenshot
    Close Browser

Fazer login com
    [Arguments]    ${usuario}    ${senha}
    Input Text        id:user-name    ${usuario}
    Input Password    id:password     ${senha}
    Click Button      id:login-button

Fazer login válido
    Fazer login com    ${USUARIO}    ${SENHA}
    Page Should Contain Element    css:.inventory_list

Adicionar produto ao carrinho
    [Arguments]    ${id_produto}
    Click Button    id:add-to-cart-${id_produto}

O carrinho deve ter
    [Arguments]    ${quantidade}
    Element Text Should Be    css:.shopping_cart_badge    ${quantidade}
