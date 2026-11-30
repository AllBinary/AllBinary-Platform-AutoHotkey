; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogUtil extends JObject {
    f_logFormatUtil := JNull
    static f_instance := JNull
    static f_LOG_SUCCESS := "org.allbinary: "

    static __New() {
        if (this.Prototype.__Class != "LogUtil")
            return
        LogUtil.f_instance := LogUtil().jinit_LogUtil_0()
    }

    initFields_LogUtil() {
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
        l_className := CommonStrings.getInstance_0().f_EMPTY
        if ((JR.getClass(l_anyType).getName_0() != JNull)) {
            l_className := JString.newString_1(StringMaker().jinit_StringMaker_0().append_1(JR.getClass(l_anyType).getName_0()).append_1(CommonSeps.getInstance_0().f_COLON).append_1(JInteger.toHexString_1(TsUtil.getInstance_0().hashCode_1(l_anyType))).toString_0())
        }
        l_message := this.f_logFormatUtil.getS_3(l_className, l_functionName, l_specialMessage)
        System.f_out.print_1(LogUtil.f_LOG_SUCCESS)
        System.f_out.println_1(l_message)
    }
    putFS_3(l_specialMessage, l_className, l_functionName) {
        l_className := JString.newString_1(StringMaker().jinit_StringMaker_0().append_1(l_className).append_1(CommonSeps.getInstance_0().f_COLON).append_1(JInteger.toHexString_1(TsUtil.getInstance_0().hashCode_1(this.f_anyType))).toString_0())
        l_message := this.f_logFormatUtil.getS_3(l_className, l_functionName, l_specialMessage)
        System.f_out.print_1(LogUtil.f_LOG_SUCCESS)
        System.f_out.println_1(l_message)
    }
    put_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        l_className := CommonStrings.getInstance_0().f_EMPTY
        if ((JR.getClass(l_anyType).getName_0() != JNull)) {
            l_className := JString.newString_1(StringMaker().jinit_StringMaker_0().append_1(JR.getClass(l_anyType).getName_0()).append_1(CommonSeps.getInstance_0().f_COLON).append_1(JInteger.toHexString_1(TsUtil.getInstance_0().hashCode_1(l_anyType))).toString_0())
        }
        l_message := this.f_logFormatUtil.get_4(l_className, l_functionName, l_specialMessage, l_exception)
        System.f_out.print_1(LogUtil.f_LOG_SUCCESS)
        System.f_out.println_1(l_message)
    }
}


