*** Settings ***
Library    RequestsLibrary

*** Variables ***
${URL_BASE}    http://localhost:3000

*** Test Cases ***
Login Valido
    [Documentation]  Verifica login Correto
    Create Session    api    ${URL_BASE}
    ${body}=    Create Dictionary    email=joaosilva@test.com    password=123456
    ${resposta}=    POST On Session    api    /login    json=${body}
    Should Be Equal As Integers    ${resposta.status_code}    200

Login Invalido
    [Documentation]  Verifica login incorreta
    Create Session    api    ${URL_BASE}
    ${body}=    Create Dictionary    email=joaosilva@test.com    password=senhaerrada
    ${resposta}=    POST On Session    api    /login    json=${body}
    Should Be Equal As Integers    ${resposta.status_code}    401
