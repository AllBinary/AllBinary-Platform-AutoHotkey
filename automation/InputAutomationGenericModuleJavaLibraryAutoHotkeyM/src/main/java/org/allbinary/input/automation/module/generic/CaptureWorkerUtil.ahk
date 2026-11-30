; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic

class CaptureWorkerUtil extends JObject {
    f_logUtil := JNull

    initFields_CaptureWorkerUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CaptureWorkerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CaptureWorkerUtil()
        return this
    }
    static processProfileActionConditions_2(l_vector, l_frame) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil.putF_3(l_commonStrings.f_START, "CaptureWorkerUtil", "processProfileActionConditions")
        l_size := l_vector.size_0()
        l_index := 0
        jforN68292 := true
        while ((jforN68292 ? (jforN68292 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_profileActionConditionInterface := l_vector.get_1(l_index)
            if (l_profileActionConditionInterface.shouldProcess_1(l_frame)) {
                l_profileActionConditionInterface.process_1(l_frame)
            } else {
            }
        }
    }
}


