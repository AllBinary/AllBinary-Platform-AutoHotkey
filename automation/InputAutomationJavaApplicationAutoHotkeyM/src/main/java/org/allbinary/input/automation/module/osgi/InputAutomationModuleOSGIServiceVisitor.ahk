; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.osgi

class InputAutomationModuleOSGIServiceVisitor extends JObject {
    static jinterfaces := " OSGIServiceVisitorInterface "
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_InputAutomationModuleOSGIServiceVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationModuleOSGIServiceVisitor_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleOSGIServiceVisitor()
        return this
    }
    visit_1_Any(l_anyType) {
        return this.visit_1(l_anyType)
    }
    visit_1_OSGIServiceInterface(l_osgiServiceInterface) {
        try {
            l_inputAutomationModuleService := l_osgiServiceInterface
            l_inputAutomationModuleInterfaceArray := l_inputAutomationModuleService.getInputAutomationModuleInterfaceArray_0()
            l_index := 0
            jforN68834 := true
            while ((jforN68834 ? (jforN68834 := false, true) : (l_index++, true)) && ((l_index < l_inputAutomationModuleInterfaceArray.Length))) {
                InputAutomationJFrame.getInstance_0().onAdd_1(InputAutomationConfigurationUtil.getChangeEvent_1(l_inputAutomationModuleInterfaceArray[l_index + 1]))
            }
            return true
        } catch Any as jcaughtN68717e {
            jcaughtN68717 := JR.caught(jcaughtN68717e)
            if (JR.instanceOf(jcaughtN68717, "Exception")) {
                l_e := jcaughtN68717
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "visit", l_e)
            return false
            } else {
                throw jcaughtN68717
            }
        }
    }
    visit_1(a1) {
        if (JR.isA(a1, "OSGIServiceInterface"))
            return this.visit_1_OSGIServiceInterface(a1)
        return this.visit_1_Any(a1)
    }
}


