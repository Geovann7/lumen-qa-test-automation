*** Settings ***
Resource    diario_resources.robot

Test Setup       Abrir navegador e realizar login
Test Teardown    Fechar navegador


*** Test Cases ***
CT23 - Tentar cadastrar entrada sem preencher texto obrigatorio
    [Documentation]    Verifica se o sistema impede o cadastro de uma entrada quando o campo de texto obrigatorio esta vazio.
    [Tags]    diario    validacao    ct23

    Acessar modulo Diario
    Abrir formulario de nova entrada
    Preencher data da entrada
    Selecionar humor Bem
    Deixar texto da entrada vazio
    Tentar salvar entrada sem texto
    Verificar bloqueio por campo obrigatorio