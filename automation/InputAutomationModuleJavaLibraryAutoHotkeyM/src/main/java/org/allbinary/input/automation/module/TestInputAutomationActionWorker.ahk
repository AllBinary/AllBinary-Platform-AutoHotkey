; Generated Code Do Not Modify
; package org.allbinary.input.automation.module

class TestInputAutomationActionWorker extends AbstractInputAutomationWorker {
    f_logUtil := JNull
    f_sleep := 0

    initFields_TestInputAutomationActionWorker() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TestInputAutomationActionWorker_4(l_sleep, l_inputAutomationActionInterface, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface) {
        this.jinit_AbstractInputAutomationWorker_1(l_inputAutomationActionInterface)
        this.initFields_TestInputAutomationActionWorker()
        this.f_logUtil.putF_3("BasicTestAttackWorder", this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_sleep := l_sleep
        return this
    }
    processBetweenWorkers_0() {
        JThread.sleep_1(2000)
    }
    process_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_PROCESS)
        l_hashtable := InputRobotFactory.getInstance_0().get_0()
        l_set := l_hashtable.keySet_0()
        l_inputTypeNameArray := l_set.toArray_0()
        l_size := l_inputTypeNameArray.Length
        l_index := 0
        jforN71555 := true
        while ((jforN71555 ? (jforN71555 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_inputTypeNameString := l_inputTypeNameArray[l_index + 1]
            l_robot := l_hashtable.get_1(l_inputTypeNameString)
            if ((this.f_sleep > 0)) {
                JThread.sleep_1(this.f_sleep)
            }
        }
    }
}


