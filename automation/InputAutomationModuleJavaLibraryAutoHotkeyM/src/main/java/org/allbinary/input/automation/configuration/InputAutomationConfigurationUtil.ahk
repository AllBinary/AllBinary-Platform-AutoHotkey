; Generated Code Do Not Modify
; package org.allbinary.input.automation.configuration

class InputAutomationConfigurationUtil extends JObject {

    initFields_InputAutomationConfigurationUtil() {
    }
    jinit_InputAutomationConfigurationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationConfigurationUtil()
        return this
    }
    static getChangeEvent_1(l_inputAutomationModuleInterface) {
        l_inputAutomationModuleConfiguration := InputAutomationModuleConfiguration().jinit_InputAutomationModuleConfiguration_1(l_inputAutomationModuleInterface)
        l_inputAutomationConfigurationModuleChangeEvent := InputAutomationConfigurationModuleChangeEvent().jinit_InputAutomationConfigurationModuleChangeEvent_1(l_inputAutomationModuleConfiguration)
        return l_inputAutomationConfigurationModuleChangeEvent
    }
}


