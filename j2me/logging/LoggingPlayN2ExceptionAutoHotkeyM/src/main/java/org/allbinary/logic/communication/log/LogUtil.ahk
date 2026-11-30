; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogUtil extends JObject {
    f_logFormatUtil := JNull
    f_LOG_SUCCESS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogUtil")
            return
        LogUtil.f_instance := LogUtil().jinit_LogUtil_0()
    }

    initFields_LogUtil() {
        this.f_logFormatUtil := LogFormatUtil.getInstance_0()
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
        if ((l_log == JNull)) {
            return
        }
        l_specialMessage := l_log.getSpecialMessage_0()
        l_anyType := l_log.getObject_0()
        l_functionName := l_log.getFunctionName_0()
        l_exception := l_log.getThrowable_0()
        this.put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
    }
    putF_3(l_specialMessage, l_anyType, l_functionName) {
        l_className := PreLogUtil.getClassName_1(l_anyType)
        if ((l_className == JNull)) {
            l_className := CommonStrings.getInstance_0().f_EMPTY
        }
        l_message := this.f_logFormatUtil.getS_3(l_className, l_functionName, l_specialMessage)
        l_playN := PlayN.getInstance_0()
        l_playN.log_0().debug_1((this.f_LOG_SUCCESS . l_message))
    }
    putFS_3(l_specialMessage, l_className, l_functionName) {
        l_message := this.f_logFormatUtil.getS_3(l_className, l_functionName, l_specialMessage)
        l_playN := PlayN.getInstance_0()
        l_playN.log_0().debug_1((this.f_LOG_SUCCESS . l_message))
    }
    put_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        l_className := PreLogUtil.getClassName_1(l_anyType)
        if ((l_className == JNull)) {
            l_className := CommonStrings.getInstance_0().f_EMPTY
        }
        l_message := this.f_logFormatUtil.get_4(l_className, l_functionName, l_specialMessage, l_exception)
        l_playN := PlayN.getInstance_0()
        if ((l_exception != JNull)) {
            l_playN.log_0().error_2((this.f_LOG_SUCCESS . l_message), l_exception)
        } else {
            l_playN.log_0().debug_1((this.f_LOG_SUCCESS . l_message))
        }
    }
}


