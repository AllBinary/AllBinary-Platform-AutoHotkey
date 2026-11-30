; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class InputAutomationClientInformationFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputAutomationClientInformationFactory")
            return
        InputAutomationClientInformationFactory.f_instance := InputAutomationClientInformation().jinit_InputAutomationClientInformation_0()
    }

    initFields_InputAutomationClientInformationFactory() {
    }

    jinit_InputAutomationClientInformationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationClientInformationFactory()
        return this
    }
    static getInstance_0() {
        return InputAutomationClientInformationFactory.f_instance
    }
}


