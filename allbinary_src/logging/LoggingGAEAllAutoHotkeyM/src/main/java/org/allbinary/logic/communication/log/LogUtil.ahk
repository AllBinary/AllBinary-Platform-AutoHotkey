; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogUtil extends JObject {
    f_logger := JNull
    f_logFormatUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogUtil")
            return
        LogUtil.f_instance := LogUtil().jinit_LogUtil_0()
    }

    initFields_LogUtil() {
        this.f_logger := Logger.getLogger_1(LogUtil.getName_0())
        this.f_logFormatUtil := LogFormatUtil.getInstance_0()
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
        this.put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
    }
    putF_3(l_specialMessage, l_anyType, l_functionName) {
        this.put_4(l_specialMessage, l_anyType, l_functionName, NullUtil.getInstance_0().f_NULL_OBJECT)
    }
    putFS_3(l_specialMessage, l_className, l_functionName) {
        this.putS_4(l_specialMessage, l_className, l_functionName, NullUtil.getInstance_0().f_NULL_OBJECT)
    }
    put_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        try {
            l_className := CommonStrings.getInstance_0().f_EMPTY
            l_clazz := JR.getClass(l_anyType)
            if ((l_clazz.getName_0() != JNull)) {
                l_className := l_clazz.getName_0()
            }
            l_message := this.f_logFormatUtil.getS_3(l_className, l_functionName, l_specialMessage)
            if ((l_exception != JNull)) {
                this.f_logger.log_3(Level.f_SEVERE, l_message, l_exception)
            } else {
                this.f_logger.log_2(Level.f_INFO, l_message)
            }
        } catch Any as jcaughtN70068e {
            jcaughtN70068 := JR.caught(jcaughtN70068e)
            if (JR.instanceOf(jcaughtN70068, "Exception")) {
                l_e := jcaughtN70068
            } else {
                throw jcaughtN70068
            }
        }
    }
    putS_4(l_specialMessage, l_className, l_functionName, l_exception) {
        try {
            l_message := this.f_logFormatUtil.getS_3(l_className, l_functionName, l_specialMessage)
            if ((l_exception != JNull)) {
                this.f_logger.log_3(Level.f_SEVERE, l_message, l_exception)
            } else {
                this.f_logger.log_2(Level.f_INFO, l_message)
            }
        } catch Any as jcaughtN70638e {
            jcaughtN70638 := JR.caught(jcaughtN70638e)
            if (JR.instanceOf(jcaughtN70638, "Exception")) {
                l_e := jcaughtN70638
            } else {
                throw jcaughtN70638
            }
        }
    }
}


