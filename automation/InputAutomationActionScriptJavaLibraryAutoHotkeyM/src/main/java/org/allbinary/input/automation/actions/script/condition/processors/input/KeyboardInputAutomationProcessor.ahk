; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyboardInputAutomationProcessor extends JObject {

    initFields_KeyboardInputAutomationProcessor() {
    }
    jinit_KeyboardInputAutomationProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_KeyboardInputAutomationProcessor()
        return this
    }
    static process_1(l_keyActionScriptInputInterface) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil.putF_3((CommonLabels.getInstance_0().f_START . l_keyActionScriptInputInterface.toString_0()), "KeyInputAutomationProcessor", l_commonStrings.f_PROCESS)
        l_inputRobotInterface := l_keyActionScriptInputInterface.getInputRobotInterface_0()
        l_integer := l_keyActionScriptInputInterface.getKeyArray_0()
        if ((l_keyActionScriptInputInterface.getDelayBetweenKeys_0() == 0)) {
            l_index := 0
            jforN70554 := true
            while ((jforN70554 ? (jforN70554 := false, true) : (l_index++, true)) && ((l_index < l_keyActionScriptInputInterface.getKeyArray_0().Length))) {
                if (l_keyActionScriptInputInterface.isPress_0()) {
                    l_inputRobotInterface.keyPress_1(l_integer[l_index + 1])
                }
            }
            JThread.sleep_1(l_keyActionScriptInputInterface.getTime_0())
            l_index := JR.i32(l_keyActionScriptInputInterface.getKeyArray_0().Length - 1)
            jforN70753 := true
            while ((jforN70753 ? (jforN70753 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                if (l_keyActionScriptInputInterface.isRelease_0()) {
                    l_inputRobotInterface.keyRelease_1(l_integer[l_index + 1])
                }
            }
        } else {
            l_index := 0
            jforN70095 := true
            while ((jforN70095 ? (jforN70095 := false, true) : (l_index++, true)) && ((l_index < l_keyActionScriptInputInterface.getKeyArray_0().Length))) {
                if (l_keyActionScriptInputInterface.isPress_0()) {
                    l_inputRobotInterface.keyPress_1(l_integer[l_index + 1])
                }
                JThread.sleep_1(l_keyActionScriptInputInterface.getTime_0())
                if (l_keyActionScriptInputInterface.isRelease_0()) {
                    l_inputRobotInterface.keyRelease_1(l_integer[l_index + 1])
                }
                l_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(l_keyActionScriptInputInterface.getDelayBetweenKeys_0())
                l_toLong := 0
                while (((!l_timeHelper.isTimeTNT_0()) || (l_toLong > 6000))) {
                    l_toLong++
                    JThread.sleep_1(50)
                }
            }
        }
    }
}


