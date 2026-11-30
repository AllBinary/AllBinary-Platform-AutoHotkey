; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogBuffer extends JObject {
    f_logUtil := JNull
    f_logEntryVector := JNull

    initFields_LogBuffer() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_LogBuffer_0() {
        this.jinit_JObject_0()
        this.initFields_LogBuffer()
        this.f_logEntryVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    add_1(l_log) {
        this.f_logEntryVector.add_1(l_log)
    }
    logAll_0() {
        l_size := this.f_logEntryVector.size_0()
        l_index := 0
        jforN68532 := true
        while ((jforN68532 ? (jforN68532 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_log := this.f_logEntryVector.get_1(l_index)
            this.f_logUtil.putL_1(l_log)
        }
    }
}


