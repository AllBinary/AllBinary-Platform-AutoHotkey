; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogFactory extends JObject {

    initFields_LogFactory() {
    }

    jinit_LogFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LogFactory()
        return this
    }
    static getInstanceNoF_3(l_specialMessage, l_anyType, l_exception) {
        return JLog().jinit_JLog_4(l_specialMessage, l_anyType, StringUtil.getInstance_0().f_EMPTY_STRING, l_exception)
    }
    static getInstance_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        return JLog().jinit_JLog_4(l_specialMessage, l_anyType, l_functionName, l_exception)
    }
    static getInstanceF_3(l_specialMessage, l_anyType, l_functionName) {
        return JLog().jinit_JLog_4(l_specialMessage, l_anyType, l_functionName, NullUtil.getInstance_0().f_NULL_OBJECT)
    }
}


