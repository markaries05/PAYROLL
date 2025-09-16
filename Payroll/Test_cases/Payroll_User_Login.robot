*** Settings ***
Library    SeleniumLibrary
Variables    ../Elements/Home_elements.yml
Resource     ../Controller/General_Controller.robot

Test Setup    Launch Browser Chrome
Test Teardown    Close Test Browser

*** Test Cases ***
Verify that user can login with valid credentials
    Input Text                        ${Login_username_field}    numberone
    Input Password                    ${Login_password_field}    @Password123
    Take Screenshot TestRail
    Click Button                      ${Login_Login_button}
    Sleep    2s
    Accept Term Handle
    Sleep    2s
    Wait Until Element Is Visible         ${Home_elements}
    Take Screenshot TestRail