; Generated Code Do Not Modify
; package admin.taghelpers

class WorkFlowRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_workFlowInterface := JNull

    initFields_WorkFlowRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_WorkFlowRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_WorkFlowRequestHelper()
        this.f_workFlowInterface := NewWorkFlowFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_hashMap, l_pageContext)
        return this
    }
    delete_0() {
        try {
            l_stringUtil := StringUtil.getInstance_0()
            WorkFlowEntityFactory.getInstance_0().create2_0().delete_2(this.f_workFlowInterface.getName_0(), l_stringUtil.f_EMPTY_STRING)
            l_success := (((("Successfully Removed the workflow with " . WorkFlowData.getInstance_0().f_NAME) . "= ") . this.f_workFlowInterface.getName_0()) . " from ")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN70459e {
            jcaughtN70459 := JR.caught(jcaughtN70459e)
            if (JR.instanceOf(jcaughtN70459, "Exception")) {
                l_e := jcaughtN70459
            try {
                l_error := (((("Failed to remove workflow with " . WorkFlowData.getInstance_0().f_NAME) . "= ") . this.f_workFlowInterface.getName_0()) . " from ")
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                    this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
                }
                throw JR.throwable(Exception().jinit_Exception_1(l_e))
            } catch Any as jcaughtN70828e {
                jcaughtN70828 := JR.caught(jcaughtN70828e)
                if (JR.instanceOf(jcaughtN70828, "Exception")) {
                    l_e2 := jcaughtN70828
                l_error := "Failed to get data from workflowinterface to set error string"
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                    this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e2)
                }
                return l_error
                } else {
                    throw jcaughtN70828
                }
            }
            } else {
                throw jcaughtN70459
            }
        }
    }
    insert_0() {
        try {
            l_success := "New User Successfully added to the Users Table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "add()")
            }
            return l_success
        } catch Any as jcaughtN71354e {
            jcaughtN71354 := JR.caught(jcaughtN71354e)
            if (JR.instanceOf(jcaughtN71354, "Exception")) {
                l_e := jcaughtN71354
            l_error := "Failed to add User"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "add()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71354
            }
        }
    }
    update_0() {
        try {
            l_success := "Updated WorkFlow Successfully"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN71742e {
            jcaughtN71742 := JR.caught(jcaughtN71742e)
            if (JR.instanceOf(jcaughtN71742, "Exception")) {
                l_e := jcaughtN71742
            l_error := "Failed to update WorkFlow"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71742
            }
        }
    }
}


