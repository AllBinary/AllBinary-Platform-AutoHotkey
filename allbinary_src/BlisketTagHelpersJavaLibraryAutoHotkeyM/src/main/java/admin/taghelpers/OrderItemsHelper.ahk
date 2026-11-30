; Generated Code Do Not Modify
; package admin.taghelpers

class OrderItemsHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_OrderItemsHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderItemsHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_OrderItemsHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := OrderItemsEntityFactory.getInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN69855e {
            jcaughtN69855 := JR.caught(jcaughtN69855e)
            if (JR.instanceOf(jcaughtN69855, "Exception")) {
                l_e := jcaughtN69855
            l_error := "Failed to drop order history table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN69855
            }
        }
    }
    create_0() {
        try {
            l_success := OrderItemsEntityFactory.getInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN70289e {
            jcaughtN70289 := JR.caught(jcaughtN70289e)
            if (JR.instanceOf(jcaughtN70289, "Exception")) {
                l_e := jcaughtN70289
            l_error := "Failed to create new order history table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70289
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(OrderItemsEntityFactory.getInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN70693e {
            jcaughtN70693 := JR.caught(jcaughtN70693e)
            if (JR.instanceOf(jcaughtN70693, "Exception")) {
                l_e := jcaughtN70693
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70693
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(OrderItemsEntityFactory.getInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN71172e {
            jcaughtN71172 := JR.caught(jcaughtN71172e)
            if (JR.instanceOf(jcaughtN71172, "Exception")) {
                l_e := jcaughtN71172
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71172
            }
        }
    }
}


