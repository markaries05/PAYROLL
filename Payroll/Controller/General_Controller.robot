*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    DateTime
Variables    ../Data/Config.yml
Variables    ../Data/Login_Data.yml
Variables    ../Elements/Login_elements.yml
Variables    ../Elements/Home_elements.yml
Variables    ../Elements/System_Setup_elemets.yml

*** Variables ***
${browsernames}
${tcname}
${testname}
*** Keywords ***
Login admin
    Input Text            ${Login_username_field}    numberone
    Input Password        ${Login_password_field}    @Password123
    Click Button           ${Login_Login_button}
    Sleep    3s
Accept Term Handle
    Wait Until Element Is Visible        ${Home_accept_term}
    Click Element                        ${Home_accept_term}
    Click Button                         ${Home_term_continue_btn}
    Sleep    1s
Launch browser chrome
    Open Browser                        ${url}    ${browser1}
    Maximize Browser Window
    Set Browser Implicit Wait           5s
    Set Global Variable    ${tcname}    ${TEST_NAME}
Set TestRail Property
    [Arguments]    ${key}    ${value}
    Set Test Documentation    ${\n}- ${key}: ${value}    append=True

Take Screenshot And Report
    ${path} =    Capture Page Screenshot    filename=screenshot-{index}-${browsernames}.png
    Set TestRail Property    testrail_attachment    ${path}

Take Screenshot TestRail
    # ${date}=    Get Current Date
    # ${date2}    Convert Date             ${date}    result_format=%Y%m%d%H%M
    ${screenshot_dir}=    Set Variable    Screenshots${/}${SUITE_NAME}${/}${testname}
    Create Directory    ${screenshot_dir}
    ${path} =    Capture Page Screenshot    filename=${screenshot_dir}${/}${tcname}-screenshot-{index}.png
    Set TestRail Property    testrail_attachment    ${path}


Close Test Browser
    Run Keyword If    '${TEST_STATUS}' != 'PASS'    Take Screenshot And Report
    Close Browser

Go to Payroll_benefits
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Benefits}
    Sleep    3S
Go to Payroll Deductions
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Deduction}
    Sleep    3S
Go to Project Title
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Project_Title}
    Sleep    3S
Go to Fund Cluster Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Fund_Cluster_Reference}
    Sleep    3S
Go to Additional/Adjustments
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Additional_Adjustments}
    Sleep    3S
Go to Hazard Pay Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Hazard_Pay_Reference}
    Sleep    3S
Go to Laundry Allowance Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Laundry_Allowance_Reference}
    Sleep    3S
Go to RATA Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_RATA_Reference}
    Sleep    3S
Go to Leave Monetization
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Leave Monetization}
    Sleep    3S
Go to SRI Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_SRI_Reference}
    Sleep    3S
Go to Subsistence Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Subsistence_Reference}
    Sleep    3S
Go to Honoraria Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Honoraria_Reference}
    Sleep    3S
Go to BAC Honoraria Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_BAC_Honoraria_Reference}
    Sleep    3S
Go to Overtime Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Overtime_Reference}
    Sleep    3S
Go to Tax Type Reference
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_Tax_Type_Reference}
    Sleep    3S
Go to SSS-Amount of Contribution
    Login admin
    Accept Term Handle
    Click Element    ${Home_System_setup}
    Sleep    1s
    Click Element    ${System_setup_Payroll_SSS-Amount_of_Contribution}
    Sleep    3S
    