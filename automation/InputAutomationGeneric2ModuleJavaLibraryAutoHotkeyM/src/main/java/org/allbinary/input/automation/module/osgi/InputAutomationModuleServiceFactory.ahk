; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.osgi

class InputAutomationModuleServiceFactory extends JObject {
    static jinterfaces := " ServiceFactory "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_inputAutomationModuleInterfaceArray := JNull

    initFields_InputAutomationModuleServiceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationModuleServiceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleServiceFactory()
        return this
    }
    getService_2(l_bundle, l_registration) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getService")
        return InputAutomationModuleService().jinit_InputAutomationModuleService_1(this.getInputAutomationModuleInterfaceArray_0())
    }
    ungetService_3(l_bundle, l_registration, l_service) {
    }
    getInputAutomationModuleInterfaceArray_0() {
        return this.f_inputAutomationModuleInterfaceArray
    }
    setInputAutomationModuleInterfaceArray_1(l_inputAutomationModuleInterfaceArray) {
        this.f_inputAutomationModuleInterfaceArray := l_inputAutomationModuleInterfaceArray
    }
}


