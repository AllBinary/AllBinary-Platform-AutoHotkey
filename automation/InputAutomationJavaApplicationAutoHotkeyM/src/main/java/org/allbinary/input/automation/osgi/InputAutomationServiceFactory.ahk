; Generated Code Do Not Modify
; package org.allbinary.input.automation.osgi

class InputAutomationServiceFactory extends JObject {
    static jinterfaces := " ServiceFactory "
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_inputAutomationServiceFactory := JNull

    static __New() {
        if (this.Prototype.__Class != "InputAutomationServiceFactory")
            return
        InputAutomationServiceFactory.f_inputAutomationServiceFactory := InputAutomationServiceFactory().jinit_InputAutomationServiceFactory_0()
    }

    initFields_InputAutomationServiceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationServiceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationServiceFactory()
        return this
    }
    static getInstance_0() {
        return InputAutomationServiceFactory.f_inputAutomationServiceFactory
    }
    getService_2(l_bundle, l_registration) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getService")
        return InputAutomationJFrame.getInstance_0()
    }
    ungetService_3(l_bundle, l_registration, l_service) {
    }
}


