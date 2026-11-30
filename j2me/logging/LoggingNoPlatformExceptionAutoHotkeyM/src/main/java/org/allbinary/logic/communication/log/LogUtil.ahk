; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogUtil")
            return
        LogUtil.f_instance := LogUtil().jinit_LogUtil_0()
    }

    initFields_LogUtil() {
    }
    static getInstance_0() {
        return LogUtil.f_instance
    }
    jinit_LogUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LogUtil()
        return this
    }
    putL_1(l_log) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    putF_3(l_specialMessage, l_anyType, l_functionName) {
    }
    putFS_3(l_specialMessage, l_className, l_functionName) {
    }
    put_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


