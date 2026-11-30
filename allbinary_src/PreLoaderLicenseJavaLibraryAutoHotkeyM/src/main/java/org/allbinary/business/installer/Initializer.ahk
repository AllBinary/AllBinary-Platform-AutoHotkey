; Generated Code Do Not Modify
; package org.allbinary.business.installer

class Initializer extends JObject {
    f_logUtil := JNull
    f_userJdbcDriver := JNull
    f_userName := JNull
    f_userUserName := JNull
    f_userPassword := JNull
    f_userSchema := JNull
    f_userServer := JNull
    f_userPort := JNull
    f_historyJdbcDriver := JNull
    f_historyName := JNull
    f_historyUserName := JNull
    f_historyPassword := JNull
    f_historySchema := JNull
    f_historyServer := JNull
    f_historyPort := JNull
    f_logJdbcDriver := JNull
    f_logName := JNull
    f_logUserName := JNull
    f_logPassword := JNull
    f_logSchema := JNull
    f_logServer := JNull
    f_logPort := JNull
    f_inventoryJdbcDriver := JNull
    f_inventoryName := JNull
    f_inventoryUserName := JNull
    f_inventoryPassword := JNull
    f_inventorySchema := JNull
    f_inventoryServer := JNull
    f_inventoryPort := JNull
    f_staticPagesJdbcDriver := JNull
    f_staticPagesName := JNull
    f_staticPagesUserName := JNull
    f_staticPagesPassword := JNull
    f_staticPagesSchema := JNull
    f_staticPagesServer := JNull
    f_staticPagesPort := JNull
    static f_MAXDB := 30
    static f_MAX := 16
    static f_MIN := 4
    static f_MINPASSWORD := 0

    initFields_Initializer() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_Initializer_1_Map(l_map) {
        this.jinit_JObject_0()
        this.initFields_Initializer()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_keys := l_map.keySet_0()
        l_keyArray := l_keys.toArray_0()
        l_size := l_keyArray.Length
        l_index := 0
        jforN72892 := true
        while ((jforN72892 ? (jforN72892 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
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
        this.getFormData_1(l_hashMap)
        return this
    }
    jinit_Initializer_1_HashMap(l_initHashMap) {
        this.jinit_JObject_0()
        this.initFields_Initializer()
        this.getFormData_1(l_initHashMap)
        return this
    }
    getFormData_1(l_hashMap) {
        try {
            l_initializerData := InitializerData.getInstance_0()
            this.f_userJdbcDriver := l_hashMap.get_1(l_initializerData.f_CUSTOMERJDBCDRIVER)
            this.f_userName := l_hashMap.get_1(l_initializerData.f_CUSTOMERNAME)
            this.f_userUserName := l_hashMap.get_1(l_initializerData.f_CUSTOMERUSERNAME)
            this.f_userPassword := l_hashMap.get_1(l_initializerData.f_CUSTOMERPASSWORD)
            this.f_userSchema := l_hashMap.get_1(l_initializerData.f_CUSTOMERSCHEMA)
            this.f_userServer := l_hashMap.get_1(l_initializerData.f_CUSTOMERSERVER)
            this.f_userPort := l_hashMap.get_1(l_initializerData.f_CUSTOMERPORT)
            this.f_historyJdbcDriver := l_hashMap.get_1(l_initializerData.f_HISTORYJDBCDRIVER)
            this.f_historyName := l_hashMap.get_1(l_initializerData.f_HISTORYNAME)
            this.f_historyUserName := l_hashMap.get_1(l_initializerData.f_HISTORYUSERNAME)
            this.f_historyPassword := l_hashMap.get_1(l_initializerData.f_HISTORYPASSWORD)
            this.f_historySchema := l_hashMap.get_1(l_initializerData.f_HISTORYSCHEMA)
            this.f_historyServer := l_hashMap.get_1(l_initializerData.f_HISTORYSERVER)
            this.f_historyPort := l_hashMap.get_1(l_initializerData.f_HISTORYPORT)
            this.f_logJdbcDriver := l_hashMap.get_1(l_initializerData.f_LOGJDBCDRIVER)
            this.f_logName := l_hashMap.get_1(l_initializerData.f_LOGNAME)
            this.f_logUserName := l_hashMap.get_1(l_initializerData.f_LOGUSERNAME)
            this.f_logPassword := l_hashMap.get_1(l_initializerData.f_LOGPASSWORD)
            this.f_logSchema := l_hashMap.get_1(l_initializerData.f_LOGSCHEMA)
            this.f_logServer := l_hashMap.get_1(l_initializerData.f_LOGSERVER)
            this.f_logPort := l_hashMap.get_1(l_initializerData.f_LOGPORT)
            this.f_inventoryJdbcDriver := l_hashMap.get_1(l_initializerData.f_INVENTORYJDBCDRIVER)
            this.f_inventoryName := l_hashMap.get_1(l_initializerData.f_INVENTORYNAME)
            this.f_inventoryUserName := l_hashMap.get_1(l_initializerData.f_INVENTORYUSERNAME)
            this.f_inventoryPassword := l_hashMap.get_1(l_initializerData.f_INVENTORYPASSWORD)
            this.f_inventorySchema := l_hashMap.get_1(l_initializerData.f_INVENTORYSCHEMA)
            this.f_inventoryServer := l_hashMap.get_1(l_initializerData.f_INVENTORYSERVER)
            this.f_inventoryPort := l_hashMap.get_1(l_initializerData.f_INVENTORYPORT)
            this.f_staticPagesJdbcDriver := l_hashMap.get_1(l_initializerData.f_STATICPAGESJDBCDRIVER)
            this.f_staticPagesName := l_hashMap.get_1(l_initializerData.f_STATICPAGESNAME)
            this.f_staticPagesUserName := l_hashMap.get_1(l_initializerData.f_STATICPAGESUSERNAME)
            this.f_staticPagesPassword := l_hashMap.get_1(l_initializerData.f_STATICPAGESPASSWORD)
            this.f_staticPagesSchema := l_hashMap.get_1(l_initializerData.f_STATICPAGESSCHEMA)
            this.f_staticPagesServer := l_hashMap.get_1(l_initializerData.f_STATICPAGESSERVER)
            this.f_staticPagesPort := l_hashMap.get_1(l_initializerData.f_STATICPAGESPORT)
        } catch Any as jcaughtN73532e {
            jcaughtN73532 := JR.caught(jcaughtN73532e)
            if (JR.instanceOf(jcaughtN73532, "Exception")) {
                l_e := jcaughtN73532
            this.f_logUtil.put_4("Unable to get form data", this, "getFormData()", l_e)
            } else {
                throw jcaughtN73532
            }
        }
    }
    isJdbcDriverValid_1(l_jdbcDriverClassPathString) {
        try {
            JClass.forName_1(l_jdbcDriverClassPathString).newInstance_0()
            return true
        } catch Any as jcaughtN76053e {
            jcaughtN76053 := JR.caught(jcaughtN76053e)
            if (JR.instanceOf(jcaughtN76053, "Exception")) {
                l_e := jcaughtN76053
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN76053
            }
        }
    }
    isValid_0() {
        l_isValid := true
        if ((!this.isJdbcDriverValid_1(this.f_userJdbcDriver))) {
            l_isValid := false
        }
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_userName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_userUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_userPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!this.isJdbcDriverValid_1(this.f_historyJdbcDriver))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_historyName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_historyUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_historyPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!this.isJdbcDriverValid_1(this.f_logJdbcDriver))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_logName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_logUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_logPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!this.isJdbcDriverValid_1(this.f_inventoryJdbcDriver))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_inventoryName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_inventoryUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_inventoryPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!this.isJdbcDriverValid_1(this.f_staticPagesJdbcDriver))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_staticPagesName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_staticPagesUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_isValid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_staticPagesPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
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
    getJdbcDriverSolutionInfo_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        l_stringBuffer.append_1("1. A JDBC driver you specified is not in your classpath.<br/>")
        l_stringBuffer.append_1("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        l_stringBuffer.append_1("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        l_stringBuffer.append_1("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        l_stringBuffer.append_1("2. The JDBC driver you specified does not exit.<br/>")
        l_stringBuffer.append_1("Solution: Get a JDBC driver. <br/>")
        l_stringBuffer.append_1("3. The JDBC driver you specified is not valid.<br/>")
        l_stringBuffer.append_1("Solution: Use a valid JDBC driver.<p/>")
        return l_stringBuffer.toString_0()
    }
    getInvalidInfo_0() {
        l_isJdbcDriversValid := true
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if ((!this.isJdbcDriverValid_1(this.f_userJdbcDriver))) {
            l_isJdbcDriversValid := false
            l_stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.f_userJdbcDriver))
        }
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_userName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_stringBuffer.append_1((((("User db name should be < " . JR.str(Initializer.f_MAXDB)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_userUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("User db username should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_userPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("User DB password should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MINPASSWORD)) . " characters in length.<br />"))
        }
        if ((!this.isJdbcDriverValid_1(this.f_historyJdbcDriver))) {
            l_isJdbcDriversValid := false
            l_stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.f_historyJdbcDriver))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_historyName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_stringBuffer.append_1((((("History db should be < " . JR.str(Initializer.f_MAXDB)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_historyUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("History db username should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_historyPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("History db password should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MINPASSWORD)) . " characters in length.<br />"))
        }
        if ((!this.isJdbcDriverValid_1(this.f_logJdbcDriver))) {
            l_isJdbcDriversValid := false
            l_stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.f_logJdbcDriver))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_logName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_stringBuffer.append_1((((("Log db should be < " . JR.str(Initializer.f_MAXDB)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_logUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("Log db username should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_logPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("Log db password should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MINPASSWORD)) . " characters in length.<br />"))
        }
        if ((!this.isJdbcDriverValid_1(this.f_inventoryJdbcDriver))) {
            l_isJdbcDriversValid := false
            l_stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.f_inventoryJdbcDriver))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_inventoryName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_stringBuffer.append_1((((("Inventory db should be < " . JR.str(Initializer.f_MAXDB)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_inventoryUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("Inventory db username should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_inventoryPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("Inventory DB password should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MINPASSWORD)) . " characters in length.<br />"))
        }
        if ((!this.isJdbcDriverValid_1(this.f_staticPagesJdbcDriver))) {
            l_isJdbcDriversValid := false
            l_stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.f_staticPagesJdbcDriver))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_staticPagesName, Initializer.f_MIN, Initializer.f_MAXDB))) {
            l_stringBuffer.append_1((((("Static Pages db should be < " . JR.str(Initializer.f_MAXDB)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_staticPagesUserName, Initializer.f_MIN, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("Static Pages db username should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MIN)) . " characters in length.<br />"))
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_staticPagesPassword, Initializer.f_MINPASSWORD, Initializer.f_MAX))) {
            l_stringBuffer.append_1((((("Static Pages DB password should be < " . JR.str(Initializer.f_MAX)) . " and > ") . JR.str(Initializer.f_MINPASSWORD)) . " characters in length.<br />"))
        }
        if ((!l_isJdbcDriversValid)) {
            l_stringBuffer.append_1(this.getJdbcDriverSolutionInfo_0())
        }
        return l_stringBuffer.toString_0()
    }
    set_0() {
        this.f_logUtil.putF_3("Creating DB connection files", this, "set()")
        l_userDbInitInfo := UserDbInitInfo().jinit_UserDbInitInfo_1(false)
        l_userDbInitInfo.setJdbcDriver_1(this.f_userJdbcDriver)
        l_userDbInitInfo.setName_1(this.f_userName)
        l_userDbInitInfo.setUserName_1(this.f_userUserName)
        l_userDbInitInfo.setPassword_1(this.f_userPassword)
        l_userDbInitInfo.setSchema_1(this.f_userSchema)
        l_userDbInitInfo.setServer_1(this.f_userServer)
        l_userDbInitInfo.setPort_1(this.f_userPort)
        l_userDbInitInfo.setHasRead_1(true)
        l_userDbInitInfo.write_0()
        l_historyDbInitInfo := HistoryDbInitInfo().jinit_HistoryDbInitInfo_1(false)
        l_historyDbInitInfo.setJdbcDriver_1(this.f_historyJdbcDriver)
        l_historyDbInitInfo.setName_1(this.f_historyName)
        l_historyDbInitInfo.setUserName_1(this.f_historyUserName)
        l_historyDbInitInfo.setPassword_1(this.f_historyPassword)
        l_historyDbInitInfo.setSchema_1(this.f_historySchema)
        l_historyDbInitInfo.setServer_1(this.f_historyServer)
        l_historyDbInitInfo.setPort_1(this.f_historyPort)
        l_historyDbInitInfo.setHasRead_1(true)
        l_historyDbInitInfo.write_0()
        l_logDbInitInfo := LogDbInitInfo().jinit_LogDbInitInfo_1(false)
        l_logDbInitInfo.setJdbcDriver_1(this.f_logJdbcDriver)
        l_logDbInitInfo.setName_1(this.f_logName)
        l_logDbInitInfo.setUserName_1(this.f_logUserName)
        l_logDbInitInfo.setPassword_1(this.f_logPassword)
        l_logDbInitInfo.setSchema_1(this.f_logSchema)
        l_logDbInitInfo.setServer_1(this.f_logServer)
        l_logDbInitInfo.setPort_1(this.f_logPort)
        l_logDbInitInfo.setHasRead_1(true)
        l_logDbInitInfo.write_0()
        l_staticPagesDbInitInfo := StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_1(false)
        l_staticPagesDbInitInfo.setJdbcDriver_1(this.f_staticPagesJdbcDriver)
        l_staticPagesDbInitInfo.setName_1(this.f_staticPagesName)
        l_staticPagesDbInitInfo.setUserName_1(this.f_staticPagesUserName)
        l_staticPagesDbInitInfo.setPassword_1(this.f_staticPagesPassword)
        l_staticPagesDbInitInfo.setSchema_1(this.f_staticPagesSchema)
        l_staticPagesDbInitInfo.setServer_1(this.f_staticPagesServer)
        l_staticPagesDbInitInfo.setPort_1(this.f_staticPagesPort)
        l_staticPagesDbInitInfo.setHasRead_1(true)
        l_staticPagesDbInitInfo.write_0()
        l_inventoryDbInitInfo := InventoryDbInitInfo().jinit_InventoryDbInitInfo_1(false)
        l_inventoryDbInitInfo.setJdbcDriver_1(this.f_inventoryJdbcDriver)
        l_inventoryDbInitInfo.setName_1(this.f_inventoryName)
        l_inventoryDbInitInfo.setUserName_1(this.f_inventoryUserName)
        l_inventoryDbInitInfo.setPassword_1(this.f_inventoryPassword)
        l_inventoryDbInitInfo.setSchema_1(this.f_inventorySchema)
        l_inventoryDbInitInfo.setServer_1(this.f_inventoryServer)
        l_inventoryDbInitInfo.setPort_1(this.f_inventoryPort)
        l_inventoryDbInitInfo.setHasRead_1(true)
        l_inventoryDbInitInfo.write_0()
        this.f_logUtil.putF_3("Created DB connection files", this, "set()")
    }
    jinit_Initializer_1(a1) {
        if (JR.isA(a1, "JMap"))
            return this.jinit_Initializer_1_Map(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_Initializer_1_HashMap(a1)
        return this.jinit_Initializer_1_Map(a1)
    }
}


