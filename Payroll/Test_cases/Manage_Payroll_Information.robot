*** Settings ***
Library    SeleniumLibrary
Library    Screenshot
Variables    ../Elements/Home_elements.yml
Variables    ../Elements/Payroll_elements.yml
Resource     ../Controller/General_Controller.robot

Test Setup    Launch Browser Chrome
Test Teardown    Close Test Browser

*** Test Cases ***
Verify that user is able to view Manage Payroll Information page	
    Login admin
    Accept Term Handle
    Sleep    1s
    Click Element        ${Home_Payroll_dd}
    Sleep    1s
    Take Screenshot TestRail
    Click Element        ${Home_Payroll_Manage_Payroll}
    Sleep    1s
    Take Screenshot TestRail
Verify that user is able to deactivate an entry
    Login admin
    Accept Term Handle
    Sleep    1s
    Click Element        ${Home_Payroll_dd}
    Sleep    1s
    Click Element        ${Home_Payroll_Manage_Payroll}
    Sleep    1s
    Take Screenshot TestRail
    Click Element        ${Payroll_Manage_payroll_advance_search_btn}
    Sleep    1s
    Input Text           ${Payroll_Manage_payroll_search_employee_name_field}    uno, numero
    Click Button         ${Payroll_Manage_payroll_search_btn}
    Sleep    1s
    Click Element        ${Payroll_Manage_payroll_table_checkbox}
    Click Button         ${Payroll_Manage_payroll_deactivate_btn}
    Handle Alert    ACCEPT
    Sleep    1s
    Element Should Be Visible    ${Payroll_Manage_payroll_success_notif}
    Sleep    1s
    Take Screenshot TestRail
    Click Element        ${Payroll_Manage_payroll_success_notif}
    Sleep    1s
    Click Element        ${Payroll_Manage_payroll_table_checkbox}
    Click Button         ${Payroll_Manage_payroll_activate_btn}
    Handle Alert    ACCEPT
    Sleep    1s