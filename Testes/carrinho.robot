*** Settings ***
Library    RequestsLibrary

*** Variables ***
${URL_BASE}    http://localhost:3000

*** Test Cases ***
Listar Carrinhos
    [Documentation]  Teste para verificar listagem de carrinhos
    Create Session    api    ${URL_BASE}
    ${resposta}=    GET On Session    api    /carrinhos
    Should Be Equal As Integers    ${resposta.status_code}    200

Cadastrar Carrinho
    [Documentation]  novo carrinho
    Create Session    api    ${URL_BASE}
    ${body}=    Create Dictionary    
    ...    produtos=[{"idProduto":"abc123","quantidade":1}]
    ${resposta}=    POST On Session    api    /carrinhos    json=${body}
    Should Be Equal As Integers    ${resposta.status_code}    201

Excluir Carrinho
    [Documentation]  excluir carrinho existente
    Create Session    api    ${URL_BASE}
    ${resposta}=    DELETE On Session    api    /carrinhos/cancelar-compra
    Should Be Equal As Integers    ${resposta.status_code}    200
