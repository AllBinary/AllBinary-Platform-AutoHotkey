; Generated Code Do Not Modify
; package org.allbinary.input.automation.robot.osgi

class InputAutomationRobotOSGIServiceVisitor extends JObject {
    static jinterfaces := " OSGIServiceVisitorInterface "
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_InputAutomationRobotOSGIServiceVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_InputAutomationRobotOSGIServiceVisitor_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationRobotOSGIServiceVisitor()
        return this
    }
    visit_1_Any(l_anyType) {
        return this.visit_1(l_anyType)
    }
    visit_1_OSGIServiceInterface(l_osgiServiceInterface) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "visit")
            l_inputAutomationRobotServiceInterface := l_osgiServiceInterface
            l_inputRobotInterfaceArray := l_inputAutomationRobotServiceInterface.getInputRobotInterfaceArray_0()
            l_index := 0
            jforN68961 := true
            while ((jforN68961 ? (jforN68961 := false, true) : (l_index++, true)) && ((l_index < l_inputRobotInterfaceArray.Length))) {
                this.f_logUtil.putF_3(("Adding: " . l_inputRobotInterfaceArray[l_index + 1].getName_0()), this, "visit")
                InputRobotFactory.getInstance_0().add_1(l_inputRobotInterfaceArray[l_index + 1])
            }
            return true
        } catch Any as jcaughtN68792e {
            jcaughtN68792 := JR.caught(jcaughtN68792e)
            if (JR.instanceOf(jcaughtN68792, "Exception")) {
                l_e := jcaughtN68792
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "visit", l_e)
            return false
            } else {
                throw jcaughtN68792
            }
        }
    }
    visit_1(a1) {
        if (JR.isA(a1, "OSGIServiceInterface"))
            return this.visit_1_OSGIServiceInterface(a1)
        return this.visit_1_Any(a1)
    }
}


