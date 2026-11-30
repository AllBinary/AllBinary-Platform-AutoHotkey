; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogFormatUtil extends JObject {
    f_timeStampUtil := JNull
    f_commonSeps := JNull
    f_NONE := JNull
    f_LOG_ERROR := JNull
    f_EMPTY := JNull
    f_STACK_TRACE := JNull
    f_TIME := JNull
    f_CLASS_NAME := JNull
    f_FUNCTION_CALL := JNull
    f_SPECIAL_MESSAGE := JNull
    f_stringUtil := JNull
    f_exceptionUtil := JNull
    f_nullUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogFormatUtil")
            return
        LogFormatUtil.f_instance := LogFormatUtil().jinit_LogFormatUtil_0()
    }

    initFields_LogFormatUtil() {
        this.f_timeStampUtil := TimeStampUtil.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_NONE := "None"
        this.f_LOG_ERROR := "`nLog-Error: "
        this.f_EMPTY := "Empty"
        this.f_STACK_TRACE := "`nStack Trace: "
        this.f_TIME := "Time: "
        this.f_CLASS_NAME := this.f_commonSeps.f_SPACE
        this.f_FUNCTION_CALL := CommonLabels.getInstance_0().f_COLON_SEP
        this.f_SPECIAL_MESSAGE := "> "
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_exceptionUtil := ExceptionUtil.getInstance_0()
        this.f_nullUtil := NullUtil.getInstance_0()
    }
    static getInstance_0() {
        return LogFormatUtil.f_instance
    }
    jinit_LogFormatUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LogFormatUtil()
        return this
    }
    get_4(l_className, l_functionName, l_specialMessage, l_exception) {
        l_stringBuffer := this.getF_2(l_className, l_functionName)
        l_stringBuffer.append_1(this.getO_1(l_exception))
        l_stringBuffer.append_1(this.f_SPECIAL_MESSAGE)
        l_stringBuffer.append_1(l_specialMessage)
        l_stringBuffer.append_1(this.f_commonSeps.f_NEW_LINE)
        return l_stringBuffer.toString_0()
    }
    getS_3(l_className, l_functionName, l_specialMessage) {
        l_stringBuffer := this.getF_2(l_className, l_functionName)
        l_stringBuffer.append_1(this.f_SPECIAL_MESSAGE)
        l_stringBuffer.append_1(l_specialMessage)
        l_stringBuffer.append_1(this.f_commonSeps.f_NEW_LINE)
        return l_stringBuffer.toString_0()
    }
    getF_2(l_className, l_functionName) {
        if ((l_functionName == JNull)) {
            l_functionName := this.f_NONE
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_TIME)
        l_stringBuffer.append_1(this.f_timeStampUtil.getAsString_0())
        l_stringBuffer.append_1(this.f_CLASS_NAME)
        l_stringBuffer.append_1(l_className)
        l_stringBuffer.append_1(this.f_FUNCTION_CALL)
        l_stringBuffer.append_1(l_functionName)
        return l_stringBuffer
    }
    getO_1(l_exception) {
        if ((!JR.eq(l_exception, this.f_nullUtil.f_NULL_OBJECT))) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_LOG_ERROR)
            l_exceptionAsString := l_exception.toString_0()
            if ((l_exceptionAsString != JNull)) {
                l_stringBuffer.append_1(l_exceptionAsString)
            } else {
                l_stringBuffer.append_1(this.f_EMPTY)
            }
            l_stringBuffer.append_1(this.f_STACK_TRACE)
            if ((!JR.eq(l_exception, this.f_nullUtil.f_NULL_OBJECT))) {
                l_stringBuffer.append_1(this.f_exceptionUtil.getStackTrace_1(l_exception))
            } else {
                l_stringBuffer.append_1(this.f_stringUtil.f_NULL_STRING)
            }
            return l_stringBuffer.toString_0()
        } else {
            return StringUtil.getInstance_0().f_EMPTY_STRING
        }
    }
}


