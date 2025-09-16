# Planejamento de Testes – Challenge 03 (ServeRest)

## Objetivo
Garantir a qualidade da API **ServeRest**, validando funcionalidades críticas de cadastro, listagem de produtos, fluxo de compra e login de usuários, através de **testes manuais e automatizados**.

## Escopo de Testes
- **Incluídos:**  
  - Cadastro de usuários (válidos e inválidos)  
  - Cadastro, listagem, atualização e exclusão de produtos  
  - Login de usuários (sucesso e falha)  
  - Fluxo de carrinho/pedido  
- **Excluídos:**  
  - Testes de performance e segurança  
  - Funcionalidades não relacionadas a cadastro, login ou compra  

## Estratégia de Testes
- **Testes Manuais:**  
  - Validar todos os cenários críticos inicialmente.  
  - Registro de execução no **Jira/QAlity**.  
- **Testes Automatizados:**  
  - Automatizar cenários críticos (CT01 a CT04).  
  - Usar **Robot Framework + RequestsLibrary**.  
  - Permitir execução rápida de regressão em futuras iterações.  

## Critérios de Aceitação
- Todos os testes críticos devem **passar no Robot Framework**.  
- Todos os casos de teste devem ser **documentados e executados no Jira/QAlity**.  
- Bugs encontrados devem ser registrados com **passo a passo e evidências**.  

## Ferramentas Utilizadas
- **Jira (QAlity)** → gestão de casos de teste e execução  
- **GitHub** → versionamento de código e documentação  
- **Robot Framework** → automação de testes  
- **Python 3.x** → ambiente de execução dos testes  

