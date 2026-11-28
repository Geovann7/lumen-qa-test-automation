*** Settings ***
Library    SeleniumLibrary




*** Variables ***
${BROWSER}              edge

${URL_BASE}      %{LUMEN_BASE_URL=http://localhost/lumen-qa-test-automation/sistema}
${URL_LOGIN}     ${URL_BASE}/login/login.html
${URL_DIARIO}    ${URL_BASE}/diario/diario.html

${CAMPO_EMAIL}          id:email
${CAMPO_SENHA}          id:senha
${BTN_ENTRAR}           id:entrar

${BTN_NOVA_ENTRADA}     id:abrirModalEntrada

${CAMPO_DATA}           id:entradaData
${CAMPO_TEXTO}          id:entradaTexto
${BTN_SALVAR}           css:button.salvar
${BTN_EDITAR}           id:vizEditar
 
${EMAIL}    %{LUMEN_EMAIL}
${SENHA}    %{LUMEN_PASSWORD}

${DATA_TESTE}           2026-10-25
${TEXTO_TESTE}          Teste automatizado do Diario
${TEXTO_EDITADO}        Registro do Diario editado pelo Robot


*** Keywords ***
Abrir navegador e realizar login
    Open Browser    ${URL_LOGIN}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${CAMPO_EMAIL}    timeout=10s
    Input Text    ${CAMPO_EMAIL}    ${EMAIL}
    Input Password    ${CAMPO_SENHA}    ${SENHA}
    Click Element    ${BTN_ENTRAR}
    Wait Until Page Does Not Contain Element    ${CAMPO_EMAIL}    timeout=10s


Acessar modulo Diario
    Go To    ${URL_DIARIO}
    Wait Until Page Contains    Meu Diário    timeout=10s


Fechar navegador
    Capture Page Screenshot
    Close Browser


Abrir formulario de nova entrada
    Wait Until Element Is Visible    ${BTN_NOVA_ENTRADA}    timeout=10s
    Click Element    ${BTN_NOVA_ENTRADA}
    Wait Until Element Is Visible    ${CAMPO_DATA}    timeout=10s


Preencher data da entrada
    Wait Until Element Is Visible    ${CAMPO_DATA}    timeout=10s
    Execute JavaScript    document.getElementById("entradaData").value = "${DATA_TESTE}";
    Execute JavaScript    document.getElementById("entradaData").dispatchEvent(new Event("input", {bubbles:true}));
    Execute JavaScript    document.getElementById("entradaData").dispatchEvent(new Event("change", {bubbles:true}));


Selecionar humor Bem
    Wait Until Element Is Visible    xpath://label[contains(@class,'humor-opcao')][.//input[@name='humor' and @value='bem']]    timeout=10s
    Click Element    xpath://label[contains(@class,'humor-opcao')][.//input[@name='humor' and @value='bem']]
    Radio Button Should Be Set To    humor    bem


Preencher texto da entrada
    Wait Until Element Is Visible    ${CAMPO_TEXTO}    timeout=10s
    Input Text    ${CAMPO_TEXTO}    ${TEXTO_TESTE}


Salvar entrada
    Click Element    ${BTN_SALVAR}


Verificar entrada salva
    Wait Until Page Contains    ${TEXTO_TESTE}    timeout=10s


Deixar texto da entrada vazio
    Wait Until Element Is Visible    ${CAMPO_TEXTO}    timeout=10s
    Clear Element Text    ${CAMPO_TEXTO}


Tentar salvar entrada sem texto
    Click Element    ${BTN_SALVAR}


Verificar bloqueio por campo obrigatorio
    ${campo_valido}=    Execute JavaScript    return document.getElementById("entradaTexto").checkValidity();
    Should Be Equal    ${campo_valido}    ${False}

    ${mensagem}=    Execute JavaScript    return document.getElementById("entradaTexto").validationMessage;
    Should Contain    ${mensagem}    Preencha

    Element Should Be Visible    ${CAMPO_TEXTO}


Abrir entrada existente para edicao
    Wait Until Page Contains    ${TEXTO_TESTE}    timeout=10s
    Wait Until Element Is Visible    xpath://div[contains(@class,'entrada-card')][.//*[contains(text(),'${TEXTO_TESTE}')]]    timeout=10s
    Click Element    xpath://div[contains(@class,'entrada-card')][.//*[contains(text(),'${TEXTO_TESTE}')]]
    Wait Until Element Is Visible    ${BTN_EDITAR}    timeout=10s
    Click Element    ${BTN_EDITAR}
    Wait Until Element Is Visible    ${CAMPO_TEXTO}    timeout=10s


Alterar texto da entrada
    Clear Element Text    ${CAMPO_TEXTO}
    Input Text    ${CAMPO_TEXTO}    ${TEXTO_EDITADO}


Salvar entrada editada
    Click Element    ${BTN_SALVAR}


Verificar entrada atualizada
    Wait Until Page Contains    ${TEXTO_EDITADO}    timeout=10s