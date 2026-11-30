; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class WorkFlowWrapper extends JObject {
    static jinterfaces := " WorkFlowInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_anyType := JNull

    initFields_WorkFlowWrapper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_WorkFlowWrapper_1(l_anyType) {
        this.jinit_JObject_0()
        this.initFields_WorkFlowWrapper()
        this.f_anyType := l_anyType
        return this
    }
    getWorkFlowObject_0() {
        return this.f_anyType
    }
    getName_0() {
        try {
            l_helperClass := JR.getClass(this.f_anyType)
            l_method := l_helperClass.getMethod_2("getName", JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result
        } catch Any as jcaughtN69480e {
            jcaughtN69480 := JR.caught(jcaughtN69480e)
            if (JR.instanceOf(jcaughtN69480, "Exception")) {
                l_e := jcaughtN69480
            l_error := "Reflection Exception"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getName()", l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1(l_error))
            } else {
                throw jcaughtN69480
            }
        }
    }
    getStoreName_0() {
        try {
            l_helperClass := JR.getClass(this.f_anyType)
            l_method := l_helperClass.getMethod_2("getStoreName", JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result
        } catch Any as jcaughtN69927e {
            jcaughtN69927 := JR.caught(jcaughtN69927e)
            if (JR.instanceOf(jcaughtN69927, "Exception")) {
                l_e := jcaughtN69927
            l_error := "Reflection Exception"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getStoreName()", l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1(l_error))
            } else {
                throw jcaughtN69927
            }
        }
    }
    process_0() {
        try {
            l_helperClass := JR.getClass(this.f_anyType)
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_PROCESS, JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70374e {
            jcaughtN70374 := JR.caught(jcaughtN70374e)
            if (JR.instanceOf(jcaughtN70374, "Exception")) {
                l_e := jcaughtN70374
            l_error := "Reflection Exception"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1(l_error))
            } else {
                throw jcaughtN70374
            }
        }
    }
}


