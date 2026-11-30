; Generated Code Do Not Modify
; package admin.taghelpers

class LogHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_LogHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_LogHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_LogHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            return LogTableEntityFactory.getInstance_0().getLogTableEntityInstance_0().dropTable_0()
        } catch Any as jcaughtN71801e {
            jcaughtN71801 := JR.caught(jcaughtN71801e)
            if (JR.instanceOf(jcaughtN71801, "Exception")) {
                l_e := jcaughtN71801
            l_error := "Failed to drop log table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN71801
            }
        }
    }
    create_0() {
        try {
            return LogTableEntityFactory.getInstance_0().getLogTableEntityInstance_0().createTable_0()
        } catch Any as jcaughtN72090e {
            jcaughtN72090 := JR.caught(jcaughtN72090e)
            if (JR.instanceOf(jcaughtN72090, "Exception")) {
                l_e := jcaughtN72090
            l_error := "Failed to create new log table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72090
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_logTableEntity := LogTableEntityFactory.getInstance_0().getLogTableEntityInstance_0()
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(l_logTableEntity, this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN72364e {
            jcaughtN72364 := JR.caught(jcaughtN72364e)
            if (JR.instanceOf(jcaughtN72364, "Exception")) {
                l_e := jcaughtN72364
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72364
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(LogTableEntityFactory.getInstance_0().getLogTableEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN72893e {
            jcaughtN72893 := JR.caught(jcaughtN72893e)
            if (JR.instanceOf(jcaughtN72893, "Exception")) {
                l_e := jcaughtN72893
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72893
            }
        }
    }
}


