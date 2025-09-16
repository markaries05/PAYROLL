*** Settings ***
Library    SeleniumLibrary
Variables    ../Elements/Home_elements.yml
Resource     ../Controller/General_Controller.robot

Test Setup    Launch Browser Chrome
Test Teardown    Close Test Browser

*** Test Cases ***
Verify that user is able to click Personnel Records
    Login admin
    Accept Term Handle
    Click Element                ${Home_Personal_records_dd}
    Element Should Be Visible    ${Home_PR_Employee_Record_dd}
    Sleep    1s
    Take Screenshot TestRail