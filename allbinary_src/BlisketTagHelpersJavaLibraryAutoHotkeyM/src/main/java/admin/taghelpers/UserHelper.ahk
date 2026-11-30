; Generated Code Do Not Modify
; package admin.taghelpers

class UserHelper extends Table {
    f_logUtil := JNull
    f_hashMap := JNull
    f_pageContext := JNull
    f_request := JNull
    f_path := JNull
    f_portion := JNull

    initFields_UserHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UserHelper_2(l_hashMap, l_pageContext) {
        this.jinit_Table_0()
        this.initFields_UserHelper()
        this.f_hashMap := l_hashMap
        this.f_pageContext := l_pageContext
        this.f_request := l_pageContext.getRequest_0()
        this.f_path := (URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        return this
    }
    delete_0() {
        try {
            l_requestHashMap := RequestParams().jinit_RequestParams_1(this.f_request).toHashMap_0()
            l_userName := UserName().jinit_UserName_1(l_requestHashMap)
            UserEntityFactory.getInstance_0().deleteWhere_2(UserData.f_USERNAME, l_userName.get_0())
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Successfully Removed the user with ")
            l_stringBuffer.append_1(UserData.f_USERNAME)
            l_stringBuffer.append_1("=")
            l_stringBuffer.append_1(l_userName.get_0())
            l_stringBuffer.append_1(" from to the user table")
            l_success := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN88985e {
            jcaughtN88985 := JR.caught(jcaughtN88985e)
            if (JR.instanceOf(jcaughtN88985, "Exception")) {
                l_e := jcaughtN88985
            l_error := (("Failed to remove user with " . UserData.f_USERNAME) . " from User table")
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN88985
            }
        }
    }
    insert_0() {
        try {
            l_userInterface := NewUserFactory.getInstance_2(this.f_request, this.f_hashMap)
            l_enable := this.f_hashMap.get_1(EntryData.getInstance_0().f_ENABLE)
            if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_enable))) {
                l_userInterface.setEnable_1(l_enable)
            }
            l_values := l_userInterface.toVector_0()
            UserEntityFactory.getInstance_0().insert_1(l_values)
            l_success := "New User Successfully added to the Users Table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "add()")
            }
            return l_success
        } catch Any as jcaughtN89783e {
            jcaughtN89783 := JR.caught(jcaughtN89783e)
            if (JR.instanceOf(jcaughtN89783, "Exception")) {
                l_e := jcaughtN89783
            l_error := "Failed to add User"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "add()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN89783
            }
        }
    }
    update_0() {
        try {
            l_user := NewUserFactory.getInstance_2(this.f_request, this.f_hashMap)
            l_values := l_user.toHashMap_0()
            UserEntityFactory.getInstance_0().update_2(l_user.getUserName_0(), l_values)
            l_success := "New User Successfully added to the Users Table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN90496e {
            jcaughtN90496 := JR.caught(jcaughtN90496e)
            if (JR.instanceOf(jcaughtN90496, "Exception")) {
                l_e := jcaughtN90496
            l_error := "Failed to add User"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN90496
            }
        }
    }
    drop_0() {
        try {
            l_success := UserEntityFactory.getInstance_0().dropTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN91043e {
            jcaughtN91043 := JR.caught(jcaughtN91043e)
            if (JR.instanceOf(jcaughtN91043, "Exception")) {
                l_e := jcaughtN91043
            l_error := "Failed to drop user table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN91043
            }
        }
    }
    create_0() {
        try {
            l_success := UserEntityFactory.getInstance_0().createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN91477e {
            jcaughtN91477 := JR.caught(jcaughtN91477e)
            if (JR.instanceOf(jcaughtN91477, "Exception")) {
                l_e := jcaughtN91477
            l_error := "Failed to create user table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN91477
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(UserEntityFactory.getInstance_0(), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN91881e {
            jcaughtN91881 := JR.caught(jcaughtN91881e)
            if (JR.instanceOf(jcaughtN91881, "Exception")) {
                l_e := jcaughtN91881
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN91881
            }
        }
    }
    backup_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(UserEntityFactory.getInstance_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN92360e {
            jcaughtN92360 := JR.caught(jcaughtN92360e)
            if (JR.instanceOf(jcaughtN92360, "Exception")) {
                l_e := jcaughtN92360
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN92360
            }
        }
    }
}


