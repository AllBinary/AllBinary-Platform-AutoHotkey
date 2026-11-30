; Generated Code Do Not Modify
; package admin.taghelpers

class BasicOptionItemsHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_BasicOptionItemsHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicOptionItemsHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_BasicOptionItemsHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    create_0() {
        try {
            l_success := BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN72023e {
            jcaughtN72023 := JR.caught(jcaughtN72023e)
            if (JR.instanceOf(jcaughtN72023, "Exception")) {
                l_e := jcaughtN72023
            l_error := "Failed to create table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72023
            }
        }
    }
    drop_0() {
        try {
            l_success := BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN72435e {
            jcaughtN72435 := JR.caught(jcaughtN72435e)
            if (JR.instanceOf(jcaughtN72435, "Exception")) {
                l_e := jcaughtN72435
            l_error := "Failed to drop pricing tables"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN72435
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_basicOptionItemsEntity := BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0()
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(l_basicOptionItemsEntity, this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN72877e {
            jcaughtN72877 := JR.caught(jcaughtN72877e)
            if (JR.instanceOf(jcaughtN72877, "Exception")) {
                l_e := jcaughtN72877
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72877
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN73406e {
            jcaughtN73406 := JR.caught(jcaughtN73406e)
            if (JR.instanceOf(jcaughtN73406, "Exception")) {
                l_e := jcaughtN73406
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73406
            }
        }
    }
}


