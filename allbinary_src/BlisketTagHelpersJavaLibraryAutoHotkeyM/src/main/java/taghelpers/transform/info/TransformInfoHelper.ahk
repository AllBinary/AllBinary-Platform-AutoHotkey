; Generated Code Do Not Modify
; package taghelpers.transform.info

class TransformInfoHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_TransformInfoHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_TransformInfoHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            return TransformInfoEntityBuilder.getInstance_0().dropTable_0()
        } catch Any as jcaughtN69894e {
            jcaughtN69894 := JR.caught(jcaughtN69894e)
            if (JR.instanceOf(jcaughtN69894, "Exception")) {
                l_e := jcaughtN69894
            l_error := "Failed to drop view info table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN69894
            }
        }
    }
    create_0() {
        try {
            return TransformInfoEntityBuilder.getInstance_0().createTable_0()
        } catch Any as jcaughtN70175e {
            jcaughtN70175 := JR.caught(jcaughtN70175e)
            if (JR.instanceOf(jcaughtN70175, "Exception")) {
                l_e := jcaughtN70175
            l_error := "Failed to create view info table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70175
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(TransformInfoEntityBuilder.getInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN70441e {
            jcaughtN70441 := JR.caught(jcaughtN70441e)
            if (JR.instanceOf(jcaughtN70441, "Exception")) {
                l_e := jcaughtN70441
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70441
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(TransformInfoEntityBuilder.getInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN70920e {
            jcaughtN70920 := JR.caught(jcaughtN70920e)
            if (JR.instanceOf(jcaughtN70920, "Exception")) {
                l_e := jcaughtN70920
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70920
            }
        }
    }
}


