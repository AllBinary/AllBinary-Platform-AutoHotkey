; Generated Code Do Not Modify
; package admin.taghelpers

class DownloadItemsHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull

    initFields_DownloadItemsHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DownloadItemsHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_DownloadItemsHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    create_0() {
        try {
            l_success := DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN69864e {
            jcaughtN69864 := JR.caught(jcaughtN69864e)
            if (JR.instanceOf(jcaughtN69864, "Exception")) {
                l_e := jcaughtN69864
            l_error := "Failed to create table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69864
            }
        }
    }
    drop_0() {
        try {
            l_success := DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN70276e {
            jcaughtN70276 := JR.caught(jcaughtN70276e)
            if (JR.instanceOf(jcaughtN70276, "Exception")) {
                l_e := jcaughtN70276
            l_error := "Failed to drop pricing tables"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN70276
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN70718e {
            jcaughtN70718 := JR.caught(jcaughtN70718e)
            if (JR.instanceOf(jcaughtN70718, "Exception")) {
                l_e := jcaughtN70718
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70718
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN71205e {
            jcaughtN71205 := JR.caught(jcaughtN71205e)
            if (JR.instanceOf(jcaughtN71205, "Exception")) {
                l_e := jcaughtN71205
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71205
            }
        }
    }
}


