; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class PreLogUtil extends JObject {
    static f_LABEL := "org.allbinary"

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
        l_className := PreLogUtil.f_LABEL
        l_actualClassName := JR.getClass(l_anyType).getName_0()
        if ((l_actualClassName != JNull)) {
            l_className := l_actualClassName
        }
        l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
        android.f_util.f_Log.i_2(PreLogUtil.f_LABEL, l_message)
    }
    static putS_3(l_specialMessage, l_className, l_functionName) {
        PreLogUtil.putSE_4(l_specialMessage, l_className, l_functionName, NullUtil.getInstance_0().f_NULL_OBJECT)
    }
    static putSE_4(l_specialMessage, l_className, l_functionName, l_exception) {
        l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
        android.f_util.f_Log.i_2(l_className, l_message)
    }
}


