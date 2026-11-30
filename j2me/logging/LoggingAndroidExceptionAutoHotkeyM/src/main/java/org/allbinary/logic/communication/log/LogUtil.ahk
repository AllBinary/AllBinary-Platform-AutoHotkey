; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogUtil extends JObject {
    f_logFormatUtil := JNull
    f_LABEL := JNull
    f_LOG_SUCCESS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogUtil")
            return
        LogUtil.f_instance := LogUtil().jinit_LogUtil_0()
    }

    initFields_LogUtil() {
        this.f_logFormatUtil := LogFormatUtil.getInstance_0()
        this.f_LABEL := "org.allbinary"
        this.f_LOG_SUCCESS := "org.allbinary: "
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
        l_specialMessage := l_log.getSpecialMessage_0()
        l_anyType := l_log.getObject_0()
        l_functionName := l_log.getFunctionName_0()
        l_exception := l_log.getThrowable_0()
        if ((l_log != JNull)) {
            this.put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
        }
    }
    putF_3(l_specialMessage, l_anyType, l_functionName) {
    }
    putFS_3(l_specialMessage, l_className, l_functionName) {
    }
    put_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        l_className := this.f_LABEL
        l_className := JR.getClass(l_anyType).getName_0()
        l_message := this.f_logFormatUtil.get_4(l_className, l_functionName, l_specialMessage, l_exception)
        android.f_util.f_Log.i_2(this.f_LABEL, (this.f_LOG_SUCCESS . l_message))
    }
}


