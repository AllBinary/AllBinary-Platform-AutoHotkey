; Generated Code Do Not Modify
; package org.allbinary.data.tables.user

class UserEntity extends AbSqlBean {
    static jinterfaces := " UserEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull
    f_COMMAND_SUCCESS_FOR_USER := JNull
    f_PASSWORD_LABEL := JNull
    f_EQUALS := JNull
    f_COMMAND_SUCCESS_BUT_LOGIN_FAILED := JNull
    f_INVALID_PASSWORD_LABEL := JNull
    f_NOT_EQUAL := JNull
    f_END_QUOTES := JNull

    initFields_UserEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "user"
        this.f_COMMAND_SUCCESS_FOR_USER := "Command Success for user: "
        this.f_PASSWORD_LABEL := " Password: "
        this.f_EQUALS := "=="
        this.f_COMMAND_SUCCESS_BUT_LOGIN_FAILED := "Command Success but login failed for user: "
        this.f_INVALID_PASSWORD_LABEL := " Password: `n`""
        this.f_NOT_EQUAL := "`"!=`""
        this.f_END_QUOTES := CommonSeps.getInstance_0().f_QUOTE
    }
    jinit_UserEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_UserEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    insert_1(l_values) {
        try {
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, this.f_INSERT)
            }
        } catch Any as jcaughtN78435e {
            jcaughtN78435 := JR.caught(jcaughtN78435e)
            if (JR.instanceOf(jcaughtN78435, "Exception")) {
                l_e := jcaughtN78435
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN78435
            }
        }
    }
    getAdministrators_0() {
        return this.getUsersWithRole_1(UserRoleFactory.getInstance_0().f_ADMINISTRATOR)
    }
    getStoreManagers_1(l_storeFrontInterface) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_usersVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_keysAndValues.put_2(UserRoleData.f_NAME.toString_0(), UserRoleFactory.getInstance_0().f_STOREMANAGER.toString_0())
        l_keysAndValues.put_2(UserData.f_PERMISSIONS, l_storeFrontInterface.getName_0())
        l_usersHashMapVector := super.getRows_1(l_keysAndValues)
        l_size := l_usersHashMapVector.size_0()
        l_i := 0
        jforN79189 := true
        while ((jforN79189 ? (jforN79189 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_userHashMap := l_usersHashMapVector.get_1(l_i)
            if ((l_userHashMap != JNull)) {
                l_usersVector.add_1(User().jinit_User_1(l_userHashMap))
            }
        }
        return l_usersVector
    }
    getCustomers_0() {
        return this.getUsersWithRole_1(UserRoleFactory.getInstance_0().f_CUSTOMER)
    }
    getUsersWithRole_1(l_userRole) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_usersVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_keysAndValues.put_2(UserRoleData.f_NAME.toString_0(), l_userRole.toString_0())
        l_usersHashMapVector := super.getRows_1(l_keysAndValues)
        l_size := l_usersHashMapVector.size_0()
        l_index := 0
        jforN79801 := true
        while ((jforN79801 ? (jforN79801 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_userHashMap := l_usersHashMapVector.get_1(l_index)
            if ((l_userHashMap != JNull)) {
                l_usersVector.add_1(User().jinit_User_1(l_userHashMap))
            }
        }
        return l_usersVector
    }
    getUsers_1(l_storeFrontInterface) {
        l_keysAndValues := StdUtil.getInstance_0().createHashMap_0()
        l_usersVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_keysAndValues.put_2(StoreFrontData.getInstance_0().f_NAME, l_storeFrontInterface.getName_0())
        l_usersHashMapVector := super.getRows_1(l_keysAndValues)
        l_size := l_usersHashMapVector.size_0()
        l_index := 0
        jforN80329 := true
        while ((jforN80329 ? (jforN80329 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_userHashMap := l_usersHashMapVector.get_1(l_index)
            if ((l_userHashMap != JNull)) {
                l_usersVector.add_1(User().jinit_User_1(l_userHashMap))
            }
        }
        return l_usersVector
    }
    getUser_1(l_userName) {
        l_row := StdUtil.getInstance_0().createHashMap_0()
        l_row.put_2(UserData.f_USERNAME, l_userName)
        l_userHashMap := super.getRow_1(l_row)
        if ((l_userHashMap != JNull)) {
            return CreateUserFactory.getInstance_1(l_userHashMap)
        } else {
            return JNull
        }
    }
    deleteWhere_2(l_key, l_value) {
        try {
            super.deleteWhere_2(l_key, l_value)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "deleteWhere")
            }
        } catch Any as jcaughtN80890e {
            jcaughtN80890 := JR.caught(jcaughtN80890e)
            if (JR.instanceOf(jcaughtN80890, "Exception")) {
                l_e := jcaughtN80890
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "deleteWhere", l_e)
            }
            } else {
                throw jcaughtN80890
            }
        }
    }
    login_2(l_userName, l_password) {
        try {
            l_isUserNameAndPasswordCorrect := 0
            l_result := super.getField_3(UserData.f_USERNAME, l_userName, UserData.f_PASSWORD)
            l_encryption := super.getField_3(UserData.f_USERNAME, l_userName, EntryData.getInstance_0().f_ENCRYPTION)
            if (((l_encryption != JNull) && (l_encryption.compareTo_1(this.f_stringUtil.f_EMPTY_STRING) != 0))) {
                l_isUserNameAndPasswordCorrect := l_result.compareTo_1(SuperCrypt().jinit_SuperCrypt_1(l_encryption.intValue_0()).encrypt_1(l_password))
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((("Command Success but login failed for user: " . l_userName) . " because user did not exist"), this, "login")
                }
                return GLOBALS2.f_LOGINFAILED
            }
            if ((l_isUserNameAndPasswordCorrect == 0)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1(this.f_COMMAND_SUCCESS_FOR_USER)
                    l_stringBuffer.append_1(l_userName)
                    l_stringBuffer.append_1(this.f_PASSWORD_LABEL)
                    l_stringBuffer.append_1(l_password)
                    l_stringBuffer.append_1(this.f_EQUALS)
                    l_stringBuffer.append_1(l_result)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "login")
                }
                return GLOBALS2.f_LOGINSUCCESS
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1(this.f_COMMAND_SUCCESS_BUT_LOGIN_FAILED)
                    l_stringBuffer.append_1(l_userName)
                    l_stringBuffer.append_1(this.f_INVALID_PASSWORD_LABEL)
                    l_stringBuffer.append_1(SuperCrypt().jinit_SuperCrypt_1(l_encryption.intValue_0()).encrypt_1(l_password))
                    l_stringBuffer.append_1(this.f_NOT_EQUAL)
                    l_stringBuffer.append_1(l_result)
                    l_stringBuffer.append_1(this.f_END_QUOTES)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "login")
                }
                return GLOBALS2.f_LOGINFAILED
            }
        } catch Any as jcaughtN81265e {
            jcaughtN81265 := JR.caught(jcaughtN81265e)
            if (JR.instanceOf(jcaughtN81265, "Exception")) {
                l_e := jcaughtN81265
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "login", l_e)
            }
            return "Error"
            } else {
                throw jcaughtN81265
            }
        }
    }
    update_2(l_userName, l_updatedValues) {
        super.updateWhere_3(UserData.f_USERNAME, l_userName, l_updatedValues)
    }
    dropTables_0() {
        return super.dropTable_0()
    }
    createTableStatement_0() {
        l_entryData := EntryData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(UserData.f_USERNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.f_PREFIXNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_FIRSTNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_LASTNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_MIDDLENAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_SUFFIXNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_COMPANY).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_POSITIONATCOMPANY).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_MAINEMAIL).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.f_SECONDARYEMAIL).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_HOMEPHONE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_CELLPHONE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_WORKPHONE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_OTHERCONTACT).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_ELECTRONICDEVICE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_FAX).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserRoleData.f_NAME.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.f_CONFIGURATION).append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL).append_1(UserData.f_PERMISSIONS).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(l_entryData.f_ENCRYPTION).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(UserData.f_SECRET).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(UserData.f_PASSWORD).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_entryData.f_ENABLE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(l_entryData.f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(l_entryData.f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(UserData.f_USERNAME).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


