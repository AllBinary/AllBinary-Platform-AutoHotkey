; Generated Code Do Not Modify
; package org.allbinary.business.installer

class InitializerDatabase extends JObject {
    f_logUtil := JNull
    f_adminDbUserName := JNull
    f_adminDbPassword := JNull
    f_adminJdbcDriver := JNull
    f_adminSchema := JNull
    f_adminServer := JNull
    f_adminPort := JNull
    f_initDb := JNull
    static f_MAXDB := 30
    static f_MAX := 16
    static f_MIN := 4
    static f_MINPASSWORD := 0

    initFields_InitializerDatabase() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InitializerDatabase_2_AbeClientInformationInterface_Map(l_abeClientInformation, l_map) {
        this.jinit_JObject_0()
        this.initFields_InitializerDatabase()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_keys := l_map.keySet_0()
        l_keyArray := l_keys.toArray_0()
        l_size := l_keyArray.Length
        l_index := 0
        jforN71901 := true
        while ((jforN71901 ? (jforN71901 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_key := l_keyArray[l_index + 1]
            l_values := l_map.get_1(l_key)
            l_hashMap.put_2(JString.newString_1(l_key), JString.newString_1(l_values[1]))
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1("key: ")
            l_stringBuffer.append_1(l_key)
            l_stringBuffer.append_1(" Value: ")
            l_stringBuffer.append_1(l_values[1])
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "getFormData()")
        }
        this.getFormData_2(l_abeClientInformation, l_hashMap)
        return this
    }
    jinit_InitializerDatabase_2_AbeClientInformationInterface_HashMap(l_abeClientInformation, l_initHashMap) {
        this.jinit_JObject_0()
        this.initFields_InitializerDatabase()
        this.getFormData_2(l_abeClientInformation, l_initHashMap)
        return this
    }
    getFormData_2(l_abeClientInformation, l_hashMap) {
        try {
            l_initializerData := InitializerData.getInstance_0()
            this.setAdminDbUserName_1(l_hashMap.get_1(l_initializerData.f_DBUSER))
            this.setAdminDbPassword_1(l_hashMap.get_1(l_initializerData.f_DBPASSWORD))
            this.setAdminJdbcDriver_1(l_hashMap.get_1(l_initializerData.f_ADMINJDBCDRIVER))
            this.setAdminSchema_1(l_hashMap.get_1(l_initializerData.f_ADMINSCHEMA))
            this.setAdminServer_1(l_hashMap.get_1(l_initializerData.f_ADMINSERVER))
            this.setAdminPort_1(l_hashMap.get_1(l_initializerData.f_ADMINPORT))
            l_dbConnectionInfo := DbConnectionInfo().jinit_DbConnectionInfo_0()
            l_adminDbName := StringUtil.getInstance_0().f_EMPTY_STRING
            l_dbConnectionInfo.setJdbcDriver_1(this.getAdminJdbcDriver_0())
            l_dbConnectionInfo.setName_1(l_adminDbName)
            l_dbConnectionInfo.setUserName_1(this.getAdminDbUserName_0())
            l_dbConnectionInfo.setPassword_1(this.getAdminDbPassword_0())
            l_dbConnectionInfo.setSchema_1(this.getAdminSchema_0())
            l_dbConnectionInfo.setServer_1(this.getAdminServer_0())
            l_dbConnectionInfo.setPort_1(this.getAdminPort_0())
            this.f_initDb := DynamicInitDb().jinit_DynamicInitDb_2(l_abeClientInformation, l_dbConnectionInfo)
        } catch Any as jcaughtN72633e {
            jcaughtN72633 := JR.caught(jcaughtN72633e)
            if (JR.instanceOf(jcaughtN72633, "Exception")) {
                l_e := jcaughtN72633
            this.f_logUtil.put_4("Unable to get form data", this, "getFormData()", l_e)
            } else {
                throw jcaughtN72633
            }
        }
    }
    isJdbcDriverValid_1(l_jdbcDriverClassPathString) {
        try {
            JClass.forName_1(l_jdbcDriverClassPathString).newInstance_0()
            return true
        } catch Any as jcaughtN73600e {
            jcaughtN73600 := JR.caught(jcaughtN73600e)
            if (JR.instanceOf(jcaughtN73600, "Exception")) {
                l_e := jcaughtN73600
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN73600
            }
        }
    }
    isValid_0() {
        l_isValid := true
        if ((!this.isJdbcDriverValid_1(this.f_adminJdbcDriver))) {
            l_isValid := false
        }
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_adminDbUserName, InitializerDatabase.f_MIN, InitializerDatabase.f_MAX))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_adminDbPassword, InitializerDatabase.f_MINPASSWORD, InitializerDatabase.f_MAX))) {
            l_isValid := false
        }
        return l_isValid
    }
    getJdbcDriverValidationInfo_1(l_jdbcDriver) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("The JDBC driver (")
        l_stringBuffer.append_1(l_jdbcDriver)
        l_stringBuffer.append_1(") you have provided is not valid.<br/>")
        return l_stringBuffer.toString_0()
    }
    getInvalidInfo_0() {
        l_isValid := true
        l_isJdbcDriversValid := true
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if ((!this.isJdbcDriverValid_1(this.f_adminJdbcDriver))) {
            l_isJdbcDriversValid := false
            l_stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.getAdminJdbcDriver_0()))
        }
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_adminDbUserName, InitializerDatabase.f_MIN, InitializerDatabase.f_MAX))) {
            l_stringBuffer.append_1((((("Admin username should be < " . JR.str(InitializerDatabase.f_MAX)) . " and > ") . JR.str(InitializerDatabase.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_adminDbPassword, InitializerDatabase.f_MINPASSWORD, InitializerDatabase.f_MAX))) {
            l_stringBuffer.append_1((((("Admin password should be < " . JR.str(InitializerDatabase.f_MAX)) . " and > ") . JR.str(InitializerDatabase.f_MINPASSWORD)) . " characters in length.<br />"))
        }
        if ((!l_isJdbcDriversValid)) {
            l_stringBuffer.append_1(InitializerData.getInstance_0().getJdbcDriverSolutionInfo_0())
        }
        return l_stringBuffer.toString_0()
    }
    createUsers_0() {
        try {
            this.f_initDb.addUsers_0()
            return true
        } catch Any as jcaughtN75187e {
            jcaughtN75187 := JR.caught(jcaughtN75187e)
            if (JR.instanceOf(jcaughtN75187, "Exception")) {
                l_e := jcaughtN75187
            this.f_logUtil.put_4("Unable to Create Users", this, "createUsers()", l_e)
            return false
            } else {
                throw jcaughtN75187
            }
        }
    }
    createDatabases_0() {
        try {
            this.f_initDb.addDatabases_0()
            return true
        } catch Any as jcaughtN75344e {
            jcaughtN75344 := JR.caught(jcaughtN75344e)
            if (JR.instanceOf(jcaughtN75344, "Exception")) {
                l_e := jcaughtN75344
            this.f_logUtil.put_4("Unable to Create Databases", this, "createDatabases()", l_e)
            return false
            } else {
                throw jcaughtN75344
            }
        }
    }
    createTables_0() {
        try {
            this.f_initDb.addTables_0()
            return true
        } catch Any as jcaughtN75497e {
            jcaughtN75497 := JR.caught(jcaughtN75497e)
            if (JR.instanceOf(jcaughtN75497, "Exception")) {
                l_e := jcaughtN75497
            this.f_logUtil.put_4("Unable to Create Tables", this, "createTables()", l_e)
            return false
            } else {
                throw jcaughtN75497
            }
        }
    }
    getAdminDbUserName_0() {
        return this.f_adminDbUserName
    }
    setAdminDbUserName_1(l_adminDbUserName) {
        this.f_adminDbUserName := l_adminDbUserName
    }
    getAdminDbPassword_0() {
        return this.f_adminDbPassword
    }
    setAdminDbPassword_1(l_adminDbPassword) {
        this.f_adminDbPassword := l_adminDbPassword
    }
    getAdminJdbcDriver_0() {
        return this.f_adminJdbcDriver
    }
    setAdminJdbcDriver_1(l_adminJdbcDriver) {
        this.f_adminJdbcDriver := l_adminJdbcDriver
    }
    getAdminSchema_0() {
        return this.f_adminSchema
    }
    setAdminSchema_1(l_adminSchema) {
        this.f_adminSchema := l_adminSchema
    }
    getAdminServer_0() {
        return this.f_adminServer
    }
    setAdminServer_1(l_adminServer) {
        this.f_adminServer := l_adminServer
    }
    getAdminPort_0() {
        return this.f_adminPort
    }
    setAdminPort_1(l_adminPort) {
        this.f_adminPort := l_adminPort
    }
    jinit_InitializerDatabase_2(a1, a2) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "JMap"))
            return this.jinit_InitializerDatabase_2_AbeClientInformationInterface_Map(a1, a2)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "HashMap"))
            return this.jinit_InitializerDatabase_2_AbeClientInformationInterface_HashMap(a1, a2)
        return this.jinit_InitializerDatabase_2_AbeClientInformationInterface_Map(a1, a2)
    }
}


