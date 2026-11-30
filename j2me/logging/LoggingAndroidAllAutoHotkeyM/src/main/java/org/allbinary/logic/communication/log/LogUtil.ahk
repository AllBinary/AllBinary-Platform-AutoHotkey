; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogUtil extends JObject {
    f_commonSeps := JNull
    f_logFormatUtil := JNull
    f_LABEL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogUtil")
            return
        LogUtil.f_instance := LogUtil().jinit_LogUtil_0()
    }

    initFields_LogUtil() {
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_logFormatUtil := LogFormatUtil.getInstance_0()
        this.f_LABEL := "org.allbinary"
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
    putFS_3(l_specialMessage, l_string, l_functionName) {
        this.putS_4(l_specialMessage, l_string, l_functionName, NullUtil.getInstance_0().f_NULL_OBJECT)
    }
    put_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        l_className := this.f_LABEL
        l_className := JString.newString_1(StringMaker().jinit_StringMaker_0().append_1(JR.getClass(l_anyType).getName_0()).append_1(this.f_commonSeps.f_COLON).append_1(JInteger.toHexString_1(TsUtil.getInstance_0().hashCode_1(l_anyType))).toString_0())
        l_message := this.f_logFormatUtil.get_4(l_className, l_functionName, l_specialMessage, l_exception)
        android.f_util.f_Log.i_2(this.f_LABEL, l_message)
    }
    putS_4(l_specialMessage, l_string, l_functionName, l_exception) {
        l_className := this.f_LABEL
        l_className := JString.newString_1(StringMaker().jinit_StringMaker_0().append_1(l_string).append_1(this.f_commonSeps.f_COLON).append_1(JInteger.toHexString_1(TsUtil.getInstance_0().hashCode_1(l_string))).toString_0())
        l_message := this.f_logFormatUtil.get_4(l_className, l_functionName, l_specialMessage, l_exception)
        android.f_util.f_Log.i_2(this.f_LABEL, l_message)
    }
}


