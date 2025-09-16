*** Settings ***
Library    RequestsLibrary

*** Variables ***
${URL_BASE}    http://localhost:3000

*** Test Cases ***
Listar Usuários
    [Documentation]  verificar lista de usuários
    Create Session    api    ${URL_BASE}
    ${resposta}=    GET On Session    api    /usuarios
    Should Be Equal As Integers    ${resposta.status_code}    200

Cadastrar Usuário
    [Documentation]  cadastrar novo usuário
    Create Session    api    ${URL_BASE}
    ${body}=    Create Dictionary    nome=Joao Silva    email=joaosilva@test.com    password=123456    administrador=true
    ${resposta}=    POST On Session    api    /usuarios    json=${body}
    Should Be Equal As Integers    ${resposta.status_code}    201
