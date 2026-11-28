*** Settings ***
Resource    diario_resources.robot

Test Setup       Abrir navegador e realizar login
Test Teardown    Fechar navegador


*** Test Cases ***
CT24 - Editar uma entrada existente
    [Documentation]    Verifica se uma entrada existente do Diario pode ser editada e salva corretamente.
    [Tags]    diario    edicao    ct24

    Acessar modulo Diario
    Abrir entrada existente para edicao
    Alterar texto da entrada
    Salvar entrada editada
    Verificar entrada atualizada