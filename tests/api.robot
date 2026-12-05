*** Settings ***
Documentation     Testes de API REST com RequestsLibrary (JSONPlaceholder)
Library           RequestsLibrary
Suite Setup       Create Session    api    https://jsonplaceholder.typicode.com
Test Tags         api

*** Test Cases ***
CT09 - Listar posts (GET)
    ${resp}=    GET On Session    api    /posts
    Status Should Be    200    ${resp}
    ${total}=    Get Length    ${resp.json()}
    Should Be Equal As Integers    ${total}    100

CT10 - Buscar post por id (GET)
    ${resp}=    GET On Session    api    /posts/1
    Should Be Equal As Integers    ${resp.json()}[id]    1

CT11 - Criar post (POST)
    ${body}=    Create Dictionary    title=Teste QA    body=Robot Framework    userId=1
    ${resp}=    POST On Session    api    /posts    json=${body}
    Status Should Be    201    ${resp}
    Should Be Equal    ${resp.json()}[title]    Teste QA

CT12 - Post inexistente retorna 404
    ${resp}=    GET On Session    api    /posts/99999    expected_status=404
    Status Should Be    404    ${resp}
