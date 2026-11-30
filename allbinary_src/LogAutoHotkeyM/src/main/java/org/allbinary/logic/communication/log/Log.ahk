; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class JLog extends JObject {
    f_logFormatUtil := JNull
    f_specialMessage := JNull
    f_anyType := JNull
    f_functionName := JNull
    f_exception := JNull

    initFields_JLog() {
        this.f_logFormatUtil := LogFormatUtil.getInstance_0()
    }
    jinit_JLog_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        this.jinit_JObject_0()
        this.initFields_JLog()
        this.f_specialMessage := l_specialMessage
        this.f_anyType := l_anyType
        this.f_functionName := l_functionName
        this.f_exception := l_exception
        return this
    }
    getSpecialMessage_0() {
        return this.f_specialMessage
    }
    getObject_0() {
        return this.f_anyType
    }
    getFunctionName_0() {
        return this.f_functionName
    }
    getThrowable_0() {
        return this.f_exception
    }
    toString_0() {
        l_className := CommonStrings.getInstance_0().f_EMPTY
        l_clazz := JR.getClass(this.f_anyType)
        if ((l_clazz.getName_0() != JNull)) {
            l_className := l_clazz.getName_0()
        }
        return this.f_logFormatUtil.get_4(l_className, this.f_functionName, this.f_specialMessage, this.f_exception)
    }
}


