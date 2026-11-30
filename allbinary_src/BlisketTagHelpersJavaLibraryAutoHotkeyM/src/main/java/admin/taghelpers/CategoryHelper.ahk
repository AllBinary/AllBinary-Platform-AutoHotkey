; Generated Code Do Not Modify
; package admin.taghelpers

class CategoryHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_CategoryHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_CategoryHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := CategoryEntityFactory.getInstance_0().getCategoryEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN69836e {
            jcaughtN69836 := JR.caught(jcaughtN69836e)
            if (JR.instanceOf(jcaughtN69836, "Exception")) {
                l_e := jcaughtN69836
            l_error := "Failed to drop Category table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN69836
            }
        }
    }
    create_0() {
        try {
            l_success := CategoryEntityFactory.getInstance_0().getCategoryEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN70278e {
            jcaughtN70278 := JR.caught(jcaughtN70278e)
            if (JR.instanceOf(jcaughtN70278, "Exception")) {
                l_e := jcaughtN70278
            l_error := "Failed to create new Category table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70278
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(CategoryEntityFactory.getInstance_0().getCategoryEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN70690e {
            jcaughtN70690 := JR.caught(jcaughtN70690e)
            if (JR.instanceOf(jcaughtN70690, "Exception")) {
                l_e := jcaughtN70690
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70690
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(CategoryEntityFactory.getInstance_0().getCategoryEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN71177e {
            jcaughtN71177 := JR.caught(jcaughtN71177e)
            if (JR.instanceOf(jcaughtN71177, "Exception")) {
                l_e := jcaughtN71177
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71177
            }
        }
    }
}


