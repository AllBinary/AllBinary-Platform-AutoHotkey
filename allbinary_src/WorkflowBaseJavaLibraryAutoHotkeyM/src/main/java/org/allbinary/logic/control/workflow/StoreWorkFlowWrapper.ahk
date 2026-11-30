; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class StoreWorkFlowWrapper extends WorkFlowWrapper {
    f_logUtil := JNull

    initFields_StoreWorkFlowWrapper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreWorkFlowWrapper_1(l_anyType) {
        this.jinit_WorkFlowWrapper_1(l_anyType)
        this.initFields_StoreWorkFlowWrapper()
        return this
    }
    getStoreName_0() {
        try {
            l_helperClass := JR.getClass(this.getWorkFlowObject_0())
            l_method := l_helperClass.getMethod_2("getStoreName", JNull)
            l_result := l_method.invoke_2(this.getWorkFlowObject_0(), JNull)
            return l_result
        } catch Any as jcaughtN69364e {
            jcaughtN69364 := JR.caught(jcaughtN69364e)
            if (JR.instanceOf(jcaughtN69364, "Exception")) {
                l_e := jcaughtN69364
            l_error := "Reflection Exception"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getStoreName()", l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1(l_error))
            } else {
                throw jcaughtN69364
            }
        }
    }
}


