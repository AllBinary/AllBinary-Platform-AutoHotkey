; Generated Code Do Not Modify
; package org.allbinary.logic.java.exception

class ExceptionUtil extends JObject {
    f_PRETEND_EXCEPTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ExceptionUtil")
            return
        ExceptionUtil.f_instance := ExceptionUtil().jinit_ExceptionUtil_0()
    }

    initFields_ExceptionUtil() {
        this.f_PRETEND_EXCEPTION := Exception().jinit_Exception_1("Not Really An Exception")
    }
    static getInstance_0() {
        return ExceptionUtil.f_instance
    }
    jinit_ExceptionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ExceptionUtil()
        return this
    }
    getStackTrace_1(l_e) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


