; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogFactory extends JObject {
    static f_LOG := JNull

    static __New() {
        if (this.Prototype.__Class != "LogFactory")
            return
        LogFactory.f_LOG := JLog().jinit_JLog_4(StringUtil.getInstance_0().f_EMPTY_STRING, NullUtil.getInstance_0().f_NULL_OBJECT, StringUtil.getInstance_0().f_EMPTY_STRING, NullUtil.getInstance_0().f_NULL_OBJECT)
    }

    initFields_LogFactory() {
    }

    jinit_LogFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LogFactory()
        return this
    }
    static getInstanceD_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_nullUtil := NullUtil.getInstance_0()
        return JLog().jinit_JLog_4(l_stringUtil.f_EMPTY_STRING, l_nullUtil.f_NULL_OBJECT, l_stringUtil.f_EMPTY_STRING, l_nullUtil.f_NULL_OBJECT)
    }
    static getInstance_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        return JLog().jinit_JLog_4(l_specialMessage, l_anyType, l_functionName, l_exception)
    }
    static getInstanceF_3(l_specialMessage, l_anyType, l_functionName) {
        return LogFactory.f_LOG
    }
}


