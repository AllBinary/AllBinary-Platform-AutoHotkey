; Generated Code Do Not Modify
; package org.allbinary.logic.java.exception

class ExceptionUtil extends JObject {
    f_PRETEND_EXCEPTION := JNull
    f_NONE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ExceptionUtil")
            return
        ExceptionUtil.f_instance := ExceptionUtil().jinit_ExceptionUtil_0()
    }

    initFields_ExceptionUtil() {
        this.f_PRETEND_EXCEPTION := Exception().jinit_Exception_1("Not Really An Exception")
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
        l_bs := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
        l_e.printStackTrace_0()
        l_output := l_bs.toString_0()
        if ((l_output != JNull)) {
            return JString.newString_1(l_output)
        }
        return this.f_NONE
    }
}


