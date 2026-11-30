; Generated Code Do Not Modify
; package admin.taghelpers

class OrderHistoryHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_OrderHistoryHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_OrderHistoryHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := OrderHistoryEntityFactory.getInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN70834e {
            jcaughtN70834 := JR.caught(jcaughtN70834e)
            if (JR.instanceOf(jcaughtN70834, "Exception")) {
                l_e := jcaughtN70834
            l_error := "Failed to drop order history table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN70834
            }
        }
    }
    create_0() {
        try {
            l_success := OrderHistoryEntityFactory.getInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN71268e {
            jcaughtN71268 := JR.caught(jcaughtN71268e)
            if (JR.instanceOf(jcaughtN71268, "Exception")) {
                l_e := jcaughtN71268
            l_error := "Failed to create new order history table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71268
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(OrderHistoryEntityFactory.getInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN71672e {
            jcaughtN71672 := JR.caught(jcaughtN71672e)
            if (JR.instanceOf(jcaughtN71672, "Exception")) {
                l_e := jcaughtN71672
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71672
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(OrderHistoryEntityFactory.getInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN72151e {
            jcaughtN72151 := JR.caught(jcaughtN72151e)
            if (JR.instanceOf(jcaughtN72151, "Exception")) {
                l_e := jcaughtN72151
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72151
            }
        }
    }
}


