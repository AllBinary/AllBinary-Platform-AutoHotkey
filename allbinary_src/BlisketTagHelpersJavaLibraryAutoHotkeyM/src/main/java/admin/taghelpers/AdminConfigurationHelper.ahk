; Generated Code Do Not Modify
; package admin.taghelpers

class AdminConfigurationHelper extends BasicTable {
    f_logUtil := JNull

    initFields_AdminConfigurationHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AdminConfigurationHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_AdminConfigurationHelper()
        return this
    }
    create_0() {
        try {
            l_success := "No Imp"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN68294e {
            jcaughtN68294 := JR.caught(jcaughtN68294e)
            if (JR.instanceOf(jcaughtN68294, "Exception")) {
                l_e := jcaughtN68294
            l_error := "Failed to create table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN68294
            }
        }
    }
    drop_0() {
        try {
            l_success := "No Imp"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN68678e {
            jcaughtN68678 := JR.caught(jcaughtN68678e)
            if (JR.instanceOf(jcaughtN68678, "Exception")) {
                l_e := jcaughtN68678
            l_error := "Failed to drop table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN68678
            }
        }
    }
    restore_0() {
        try {
            l_success := "No Imp"
            return l_success
        } catch Any as jcaughtN69092e {
            jcaughtN69092 := JR.caught(jcaughtN69092e)
            if (JR.instanceOf(jcaughtN69092, "Exception")) {
                l_e := jcaughtN69092
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69092
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_success
        } catch Any as jcaughtN69373e {
            jcaughtN69373 := JR.caught(jcaughtN69373e)
            if (JR.instanceOf(jcaughtN69373, "Exception")) {
                l_e := jcaughtN69373
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69373
            }
        }
    }
}


