; Generated Code Do Not Modify
; package org.allbinary.logic.java.exception

class ExceptionUtil extends JObject {
    f_NONE := JNull
    static f_instance := JNull
    static f_PRETEND_EXCEPTION := JNull

    static __New() {
        if (this.Prototype.__Class != "ExceptionUtil")
            return
        ExceptionUtil.f_instance := ExceptionUtil().jinit_ExceptionUtil_0()
        ExceptionUtil.f_PRETEND_EXCEPTION := Exception().jinit_Exception_1("Not Really An Exception")
    }

    initFields_ExceptionUtil() {
        this.f_NONE := "No Stack Trace"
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
        l_e.printStackTrace_0()
        return this.f_NONE
    }
}


