; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class PreLogUtil extends JObject {
    static f_LOG_SUCCESS := "org.allbinary: "

    initFields_PreLogUtil() {
    }
    jinit_PreLogUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PreLogUtil()
        return this
    }
    static put_3(l_specialMessage, l_anyType, l_functionName) {
        l_className := PreLogUtil.getClassName_1(l_anyType)
        if ((l_className == JNull)) {
            l_className := CommonStrings.getInstance_0().f_EMPTY
        }
        l_className := StringMaker().jinit_StringMaker_0().append_1(l_className).append_1(CommonSeps.getInstance_0().f_FORWARD_SLASH).append_1(StringUtil.getInstance_0().toString_1(l_anyType)).toString_0()
        l_message := LogFormatUtil.getInstance_0().getS_3(l_className, l_functionName, l_specialMessage)
        PlayN.getInstance_0().log_0().debug_1((PreLogUtil.f_LOG_SUCCESS . l_message))
    }
    static putOE_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        l_className := PreLogUtil.getClassName_1(l_anyType)
        if ((l_className == JNull)) {
            l_className := CommonStrings.getInstance_0().f_EMPTY
        }
        l_className := StringMaker().jinit_StringMaker_0().append_1(l_className).append_1(CommonSeps.getInstance_0().f_FORWARD_SLASH).append_1(StringUtil.getInstance_0().toString_1(l_anyType)).toString_0()
        l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
        PlayN.getInstance_0().log_0().error_2((PreLogUtil.f_LOG_SUCCESS . l_message), l_exception)
    }
    static putS_3(l_specialMessage, l_className, l_functionName) {
        l_message := LogFormatUtil.getInstance_0().getS_3(l_className, l_functionName, l_specialMessage)
        PlayN.getInstance_0().log_0().debug_1((PreLogUtil.f_LOG_SUCCESS . l_message))
    }
    static putSE_4(l_specialMessage, l_className, l_functionName, l_exception) {
        l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
        PlayN.getInstance_0().log_0().error_2((PreLogUtil.f_LOG_SUCCESS . l_message), l_exception)
    }
    static getClassName_1(l_anyType) {
        throw JR.abstractMethod("getClassName")
    }
}


