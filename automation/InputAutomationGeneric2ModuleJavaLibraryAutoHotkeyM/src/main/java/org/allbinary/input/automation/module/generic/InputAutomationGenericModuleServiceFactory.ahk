; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic

class InputAutomationGenericModuleServiceFactory extends InputAutomationModuleServiceFactory {
    f_logUtil := JNull
    static f_inputAutomationGenericModuleServiceFactory := JNull

    static __New() {
        if (this.Prototype.__Class != "InputAutomationGenericModuleServiceFactory")
            return
        InputAutomationGenericModuleServiceFactory.f_inputAutomationGenericModuleServiceFactory := InputAutomationGenericModuleServiceFactory().jinit_InputAutomationGenericModuleServiceFactory_0()
    }

    initFields_InputAutomationGenericModuleServiceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InputAutomationGenericModuleServiceFactory_0() {
        this.jinit_InputAutomationModuleServiceFactory_0()
        this.initFields_InputAutomationGenericModuleServiceFactory()
        try {
            l_inputAutomationModuleInterfaceArray := JR.newArray(1, JNull)
            l_inputAutomationModuleInterfaceArray[1] := GenericModuleFactory().jinit_GenericModuleFactory_0()
            this.setInputAutomationModuleInterfaceArray_1(l_inputAutomationModuleInterfaceArray)
        } catch Any as jcaughtN67652e {
            jcaughtN67652 := JR.caught(jcaughtN67652e)
            if (JR.instanceOf(jcaughtN67652, "Exception")) {
                l_e := jcaughtN67652
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN67652
            }
        }
        return this
    }
    static getInstance_0() {
        return InputAutomationGenericModuleServiceFactory.f_inputAutomationGenericModuleServiceFactory
    }
}


