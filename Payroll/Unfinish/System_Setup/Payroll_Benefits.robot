*** Settings ***
Library    SeleniumLibrary
Variables    ../../Elements/Home_elements.yml
Variables    ../../Elements/System_Setup_elemets.yml
Resource     ../../Controller/General_Controller.robot

Test Setup    Launch Browser Chrome
Test Teardown    Close Test Browser

*** Test Cases ***

