; Generated Code Do Not Modify
; package taghelpers

class StoreTagWorkFlowHelper extends TagHelper {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_storeWorkFlowInterface := JNull

    initFields_StoreTagWorkFlowHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_StoreTagWorkFlowHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_StoreTagWorkFlowHelper()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
            this.f_logUtil.putF_3(("Properties: " . l_hashMap.toString_0()), this, "StoreTagWorkFlowHelper()")
        }
        this.f_storeWorkFlowInterface := StoreTagWorkFlowFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_hashMap, l_pageContext)
        return this
    }
    process_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3("Process", this, this.f_commonStrings.f_PROCESS)
            }
            return this.f_storeWorkFlowInterface.process_0()
        } catch Any as jcaughtN69624e {
            jcaughtN69624 := JR.caught(jcaughtN69624e)
            if (JR.instanceOf(jcaughtN69624, "Exception")) {
                l_e := jcaughtN69624
            l_error := "Failed to process workflow: "
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69624
            }
        }
    }
}


