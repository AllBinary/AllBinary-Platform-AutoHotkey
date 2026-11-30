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
        if ((l_e != JNull)) {
            l_byteArrayOutputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_printStream := PrintStream().jinit_PrintStream_1(l_byteArrayOutputStream)
            l_e.printStackTrace_1(l_printStream)
            l_output := l_byteArrayOutputStream.toString_0()
            return JString.newString_1(l_output)
        }
        return this.f_NONE
    }
}


