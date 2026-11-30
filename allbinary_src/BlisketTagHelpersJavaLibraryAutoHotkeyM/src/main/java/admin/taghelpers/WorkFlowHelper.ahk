; Generated Code Do Not Modify
; package admin.taghelpers

class WorkFlowHelper extends BasicTable {
    f_logUtil := JNull
    f_hashMap := JNull
    f_pageContext := JNull
    f_portion := JNull

    initFields_WorkFlowHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_WorkFlowHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_WorkFlowHelper()
        this.f_hashMap := l_hashMap
        this.f_pageContext := l_pageContext
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            return WorkFlowEntityFactory.getInstance_0().create2_0().dropTable_0()
        } catch Any as jcaughtN70011e {
            jcaughtN70011 := JR.caught(jcaughtN70011e)
            if (JR.instanceOf(jcaughtN70011, "Exception")) {
                l_e := jcaughtN70011
            l_error := "Failed to drop view info table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN70011
            }
        }
    }
    create_0() {
        try {
            return WorkFlowEntityFactory.getInstance_0().create2_0().createTable_0()
        } catch Any as jcaughtN70300e {
            jcaughtN70300 := JR.caught(jcaughtN70300e)
            if (JR.instanceOf(jcaughtN70300, "Exception")) {
                l_e := jcaughtN70300
            l_error := "Failed to create workflow table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70300
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(WorkFlowEntityFactory.getInstance_0().create2_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN70574e {
            jcaughtN70574 := JR.caught(jcaughtN70574e)
            if (JR.instanceOf(jcaughtN70574, "Exception")) {
                l_e := jcaughtN70574
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70574
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(WorkFlowEntityFactory.getInstance_0().create2_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN71061e {
            jcaughtN71061 := JR.caught(jcaughtN71061e)
            if (JR.instanceOf(jcaughtN71061, "Exception")) {
                l_e := jcaughtN71061
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71061
            }
        }
    }
}


