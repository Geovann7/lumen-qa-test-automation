*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Teste - Abrir Edge
    Open Browser    https://www.google.com    edge
    Sleep    3s
    Close Browser