; Generated Code Do Not Modify
; package admin.taghelpers

class InventoryHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_InventoryHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InventoryHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_InventoryHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN70728e {
            jcaughtN70728 := JR.caught(jcaughtN70728e)
            if (JR.instanceOf(jcaughtN70728, "Exception")) {
                l_e := jcaughtN70728
            l_error := "Failed to drop inventory table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN70728
            }
        }
    }
    create_0() {
        try {
            l_success := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN71170e {
            jcaughtN71170 := JR.caught(jcaughtN71170e)
            if (JR.instanceOf(jcaughtN71170, "Exception")) {
                l_e := jcaughtN71170
            l_error := "Failed to create new inventory table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71170
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN71582e {
            jcaughtN71582 := JR.caught(jcaughtN71582e)
            if (JR.instanceOf(jcaughtN71582, "Exception")) {
                l_e := jcaughtN71582
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71582
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN72069e {
            jcaughtN72069 := JR.caught(jcaughtN72069e)
            if (JR.instanceOf(jcaughtN72069, "Exception")) {
                l_e := jcaughtN72069
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72069
            }
        }
    }
}


