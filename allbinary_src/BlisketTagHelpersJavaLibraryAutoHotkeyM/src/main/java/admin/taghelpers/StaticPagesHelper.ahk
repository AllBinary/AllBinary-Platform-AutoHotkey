; Generated Code Do Not Modify
; package admin.taghelpers

class StaticPagesHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_StaticPagesHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StaticPagesHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_StaticPagesHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := StaticPagesEntityFactory.getInstance_0().getStaticPagesEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN69844e {
            jcaughtN69844 := JR.caught(jcaughtN69844e)
            if (JR.instanceOf(jcaughtN69844, "Exception")) {
                l_e := jcaughtN69844
            l_error := "Failed to drop staticpages table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN69844
            }
        }
    }
    create_0() {
        try {
            l_success := StaticPagesEntityFactory.getInstance_0().getStaticPagesEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN70286e {
            jcaughtN70286 := JR.caught(jcaughtN70286e)
            if (JR.instanceOf(jcaughtN70286, "Exception")) {
                l_e := jcaughtN70286
            l_error := "Failed to create new staticpage table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70286
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(StaticPagesEntityFactory.getInstance_0().getStaticPagesEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN70698e {
            jcaughtN70698 := JR.caught(jcaughtN70698e)
            if (JR.instanceOf(jcaughtN70698, "Exception")) {
                l_e := jcaughtN70698
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70698
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(StaticPagesEntityFactory.getInstance_0().getStaticPagesEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN71175e {
            jcaughtN71175 := JR.caught(jcaughtN71175e)
            if (JR.instanceOf(jcaughtN71175, "Exception")) {
                l_e := jcaughtN71175
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71175
            }
        }
    }
}


