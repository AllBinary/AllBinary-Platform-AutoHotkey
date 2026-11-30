; Generated Code Do Not Modify
; package admin.taghelpers

class InitHelper extends BasicTable {
    f_logUtil := JNull

    initFields_InitHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InitHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_InitHelper()
        return this
    }
    drop_0() {
        try {
            if (InitInfoEntity().jinit_InitInfoEntity_0().dropTable_0()) {
                return "Table Dropped Successfully"
            } else {
                return "Failed To Drop Table"
            }
        } catch Any as jcaughtN70746e {
            jcaughtN70746 := JR.caught(jcaughtN70746e)
            if (JR.instanceOf(jcaughtN70746, "Exception")) {
                l_e := jcaughtN70746
            l_error := "Failed to drop log table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN70746
            }
        }
    }
    create_0() {
        try {
            return InitInfoEntity().jinit_InitInfoEntity_0().createTable_0()
        } catch Any as jcaughtN71039e {
            jcaughtN71039 := JR.caught(jcaughtN71039e)
            if (JR.instanceOf(jcaughtN71039, "Exception")) {
                l_e := jcaughtN71039
            l_error := "Failed to create new log table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71039
            }
        }
    }
    view_0() {
        try {
            l_success := "Fix Me"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "view()")
            }
            return l_success
        } catch Any as jcaughtN71301e {
            jcaughtN71301 := JR.caught(jcaughtN71301e)
            if (JR.instanceOf(jcaughtN71301, "Exception")) {
                l_e := jcaughtN71301
            l_error := "Failed to view Log table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71301
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := "Fix Me"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN71689e {
            jcaughtN71689 := JR.caught(jcaughtN71689e)
            if (JR.instanceOf(jcaughtN71689, "Exception")) {
                l_e := jcaughtN71689
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71689
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := "Fix Me"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN72108e {
            jcaughtN72108 := JR.caught(jcaughtN72108e)
            if (JR.instanceOf(jcaughtN72108, "Exception")) {
                l_e := jcaughtN72108
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72108
            }
        }
    }
}


