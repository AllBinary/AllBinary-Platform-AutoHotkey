; Generated Code Do Not Modify
; package admin.taghelpers

class PermissionItemsHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_PermissionItemsHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PermissionItemsHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_PermissionItemsHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    create_0() {
        try {
            l_success := PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN69852e {
            jcaughtN69852 := JR.caught(jcaughtN69852e)
            if (JR.instanceOf(jcaughtN69852, "Exception")) {
                l_e := jcaughtN69852
            l_error := "Failed to create table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69852
            }
        }
    }
    drop_0() {
        try {
            l_success := PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN70264e {
            jcaughtN70264 := JR.caught(jcaughtN70264e)
            if (JR.instanceOf(jcaughtN70264, "Exception")) {
                l_e := jcaughtN70264
            l_error := "Failed to drop pricing tables"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN70264
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN70706e {
            jcaughtN70706 := JR.caught(jcaughtN70706e)
            if (JR.instanceOf(jcaughtN70706, "Exception")) {
                l_e := jcaughtN70706
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70706
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN71200e {
            jcaughtN71200 := JR.caught(jcaughtN71200e)
            if (JR.instanceOf(jcaughtN71200, "Exception")) {
                l_e := jcaughtN71200
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71200
            }
        }
    }
}


