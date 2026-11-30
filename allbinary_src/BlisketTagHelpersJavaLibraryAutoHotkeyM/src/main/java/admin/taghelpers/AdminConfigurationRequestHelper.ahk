; Generated Code Do Not Modify
; package admin.taghelpers

class AdminConfigurationRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_request := JNull

    initFields_AdminConfigurationRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AdminConfigurationRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_AdminConfigurationRequestHelper()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.f_request := l_pageContext.getRequest_0()
        return this
    }
    insert_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "insert()")
            }
            l_success := "Successfully inserted AdminConfiguration"
            l_adminConfigurationInterface := AdminConfiguration().jinit_AdminConfiguration_1(this.f_request)
            l_adminConfigurationInterface.write_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN68738e {
            jcaughtN68738 := JR.caught(jcaughtN68738e)
            if (JR.instanceOf(jcaughtN68738, "Exception")) {
                l_e := jcaughtN68738
            l_error := "Failed to created AdminConfiguration"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN68738
            }
        }
    }
    delete_0() {
        try {
            l_success := "Successfully deleted AdminConfiguration"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN69321e {
            jcaughtN69321 := JR.caught(jcaughtN69321e)
            if (JR.instanceOf(jcaughtN69321, "Exception")) {
                l_e := jcaughtN69321
            l_error := "Failed to delete"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69321
            }
        }
    }
    update_0() {
        try {
            l_success := "Updated AdminConfiguration Successful"
            l_adminConfigurationInterface := AdminConfiguration().jinit_AdminConfiguration_1(this.f_request)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN69705e {
            jcaughtN69705 := JR.caught(jcaughtN69705e)
            if (JR.instanceOf(jcaughtN69705, "Exception")) {
                l_e := jcaughtN69705
            l_error := "Failed to update"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69705
            }
        }
    }
}


