*** Settings ***
Resource    diario_resources.robot

Test Setup       Abrir navegador e realizar login
Test Teardown    Fechar navegador


*** Test Cases ***
CT22 - Cadastrar uma nova entrada com dados validos
    [Documentation]    Verifica o cadastro de uma nova entrada no modulo Diario utilizando dados validos.
    [Tags]    diario    cadastro    ct22

    Acessar modulo Diario
    Abrir formulario de nova entrada
    Preencher data da entrada
    Selecionar humor Bem
    Preencher texto da entrada
    Salvar entrada
    Verificar entrada salva