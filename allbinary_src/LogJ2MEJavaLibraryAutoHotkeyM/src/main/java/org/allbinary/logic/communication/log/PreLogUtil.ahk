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
        PreLogUtil.putOE_4(l_specialMessage, l_anyType, l_functionName, NullUtil.getInstance_0().f_NULL_OBJECT)
    }
    static putOE_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        l_className := CommonStrings.getInstance_0().f_EMPTY
        if ((JR.getClass(l_anyType).getName_0() != JNull)) {
            l_className := JString.newString_1(JR.getClass(l_anyType).getName_0())
        }
        l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
        System.f_out.print_1(PreLogUtil.f_LOG_SUCCESS)
        System.f_out.println_1(l_message)
    }
    static putS_3(l_specialMessage, l_className, l_functionName) {
        PreLogUtil.putSE_4(l_specialMessage, l_className, l_functionName, NullUtil.getInstance_0().f_NULL_OBJECT)
    }
    static putSE_4(l_specialMessage, l_className, l_functionName, l_exception) {
        l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
        System.f_out.print_1(PreLogUtil.f_LOG_SUCCESS)
        System.f_out.println_1(l_message)
    }
    static getClassName_1(l_anyType) {
        return JR.getClass(l_anyType).getName_0()
    }
}


