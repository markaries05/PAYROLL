*** Settings ***
Library    SeleniumLibrary
Variables    ../Elements/Home_elements.yml
Resource     ../Controller/General_Controller.robot

Test Setup    Launch Browser Chrome
Test Teardown    Close Test Browser

*** Test Cases ***
Verify that user can login as an employee user with valid credentials
    Input Text                        ${Login_username_field}    TU01
    Input Password                    ${Login_password_field}    @Password123
    Take Screenshot TestRail
    Click Button                      ${Login_Login_button}
    Sleep    2s
    Accept Term Handle
    Sleep    2s
    Wait Until Element Is Visible         ${Home_elements}
    Take Screenshot TestRail
    
Verify that user can login as an employee user with invalid credentials
    Input Text                        ${Login_username_field}    TU01
    Input Password                    ${Login_password_field}    @Password1236 
    Take Screenshot TestRail
    Click Button                      ${Login_Login_button}
    Wait Until Element Is Visible     ${Login_incorrect_credential_warning}
    Sleep    1s
    Take Screenshot TestRail
Verify that there is a dropdown menu after clicking the name of the user
    Input Text                        ${Login_username_field}    TU01
    Input Password                    ${Login_password_field}    @Password123
    Take Screenshot TestRail
    Click Button                      ${Login_Login_button}
    Sleep    2s
    Accept Term Handle
    Sleep    2s
    Wait Until Element Is Visible         ${Home_elements}
    Click Element                      ${Home_settings_dd_click}
    Sleep    1s
    Take Screenshot TestRail
    
    