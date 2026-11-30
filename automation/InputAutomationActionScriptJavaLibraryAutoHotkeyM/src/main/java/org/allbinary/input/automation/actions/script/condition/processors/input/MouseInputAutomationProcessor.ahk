; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class MouseInputAutomationProcessor extends JObject {

    initFields_MouseInputAutomationProcessor() {
    }
    jinit_MouseInputAutomationProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_MouseInputAutomationProcessor()
        return this
    }
    static process_1(l_mouseActionScriptInputInterface) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Start - Processing Mouse Input at: ").append_1(l_mouseActionScriptInputInterface.getPoint_0().toString_0()).append_1(" clicks: ").appendint_1(l_mouseActionScriptInputInterface.getButtonClicks_0()).toString_0(), "MouseInputAutomationProcessor", l_commonStrings.f_PROCESS)
        l_inputRobotInterface := l_mouseActionScriptInputInterface.getInputRobotInterface_0()
        if (((l_mouseActionScriptInputInterface.getPoint_0().f_x != JR.i32(-(1))) && (l_mouseActionScriptInputInterface.getPoint_0().f_y != JR.i32(-(1))))) {
            l_inputRobotInterface.mouseMove_1(l_mouseActionScriptInputInterface.getPoint_0())
        }
        JThread.sleep_1(l_mouseActionScriptInputInterface.getTime_0())
        if ((l_mouseActionScriptInputInterface.getButtonClicks_0() != 0)) {
            l_inputRobotInterface.mousePress_1(l_mouseActionScriptInputInterface.getButtonClicks_0())
            JThread.sleep_1(l_mouseActionScriptInputInterface.getTime_0())
            l_inputRobotInterface.mouseRelease_1(l_mouseActionScriptInputInterface.getButtonClicks_0())
        }
        JThread.sleep_1(l_mouseActionScriptInputInterface.getTime_0())
    }
}


