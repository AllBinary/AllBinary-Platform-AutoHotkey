; Generated Code Do Not Modify
; package admin.taghelpers

class StoreFrontsHelper extends BasicTable {
    f_logUtil := JNull
    f_portion := JNull
    f_commonPhoneStrings := JNull
    static f_CLASS := "class"
    static f_TEXT := "text"

    initFields_StoreFrontsHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
    }
    jinit_StoreFrontsHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_StoreFrontsHelper()
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    drop_0() {
        try {
            l_success := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN70765e {
            jcaughtN70765 := JR.caught(jcaughtN70765e)
            if (JR.instanceOf(jcaughtN70765, "Exception")) {
                l_e := jcaughtN70765
            l_error := "Failed to drop storefronts table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN70765
            }
        }
    }
    create_0() {
        try {
            l_success := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN71207e {
            jcaughtN71207 := JR.caught(jcaughtN71207e)
            if (JR.instanceOf(jcaughtN71207, "Exception")) {
                l_e := jcaughtN71207
            l_error := "Failed to create new storefronts table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71207
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN71616e {
            jcaughtN71616 := JR.caught(jcaughtN71616e)
            if (JR.instanceOf(jcaughtN71616, "Exception")) {
                l_e := jcaughtN71616
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71616
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN72100e {
            jcaughtN72100 := JR.caught(jcaughtN72100e)
            if (JR.instanceOf(jcaughtN72100, "Exception")) {
                l_e := jcaughtN72100
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72100
            }
        }
    }
    generateSelect_0() {
        try {
            l_success := CommonSeps.getInstance_0().f_SPACE
            l_storeNamesVector := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().getStoreFrontNames_0()
            l_storeSelect := HtmlSelect().jinit_HtmlSelect_4(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_commonPhoneStrings.f_ONE, StoreFrontData.getInstance_0().f_SELECTSTORENAME, StringUtil.getInstance_0().f_EMPTY_STRING)
            l_storeSelect.addAttribute_2(StoreFrontsHelper.f_CLASS, StoreFrontsHelper.f_TEXT)
            l_size := l_storeNamesVector.size_0()
            l_index := 0
            jforN73059 := true
            while ((jforN73059 ? (jforN73059 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_storeName := l_storeNamesVector.get_1(l_index)
                l_storeSelect.addOption_1(l_storeName)
            }
            l_success := (JR.str(l_success) . JR.str(l_storeSelect))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "generateSelect()")
            }
            return l_success
        } catch Any as jcaughtN72707e {
            jcaughtN72707 := JR.caught(jcaughtN72707e)
            if (JR.instanceOf(jcaughtN72707, "Exception")) {
                l_e := jcaughtN72707
            l_error := "Failed to generate storefronts select"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateSelect()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72707
            }
        }
    }
}


