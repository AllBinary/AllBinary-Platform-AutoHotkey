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
    init_0() {
        PreLogUtil.put_3("Loggin Initialized", this, "init()")
    }
    putL_1(l_log) {
        l_exception := l_log.getThrowable_0()
        try {
            if ((l_exception != JNull)) {
                l_specialMessage := l_log.getSpecialMessage_0()
                l_anyType := l_log.getObject_0()
                l_functionName := l_log.getFunctionName_0()
                l_className := CommonStrings.getInstance_0().f_EMPTY
                l_clazz := JR.getClass(l_anyType)
                if ((l_clazz.getName_0() != JNull)) {
                    l_className := l_clazz.getName_0()
                }
                l_message := this.f_logFormatUtil.get_4(l_className, l_functionName, l_specialMessage, l_exception)
                this.f_logger.log_2(Level.f_INFO, l_message)
            }
        } catch Any as jcaughtN69586e {
            jcaughtN69586 := JR.caught(jcaughtN69586e)
            if (JR.instanceOf(jcaughtN69586, "Exception")) {
                l_e := jcaughtN69586
            } else {
                throw jcaughtN69586
            }
        }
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
        } catch Any as jcaughtN70134e {
            jcaughtN70134 := JR.caught(jcaughtN70134e)
            if (JR.instanceOf(jcaughtN70134, "Exception")) {
                l_e := jcaughtN70134
            } else {
                throw jcaughtN70134
            }
        }
    }
}


