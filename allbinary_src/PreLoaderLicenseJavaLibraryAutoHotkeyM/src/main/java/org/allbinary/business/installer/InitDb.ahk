; Generated Code Do Not Modify
; package org.allbinary.business.installer

class InitDb extends JObject {
    f_anyType := JNull
    f_METHOD_CALL_GET_HOST_NAME := JNull
    f_METHOD_CALL_ADD_USERS := JNull
    f_METHOD_CALL_ADD_DATABASES := JNull
    f_METHOD_CALL_ADD_TABLES := JNull
    f_METHOD_CALL_TEMP_MAIN_PATH := JNull
    f_METHOD_CALL_MAIN_PATH := JNull

    initFields_InitDb() {
        this.f_METHOD_CALL_GET_HOST_NAME := "getHostName"
        this.f_METHOD_CALL_ADD_USERS := "addUsers"
        this.f_METHOD_CALL_ADD_DATABASES := "addDatabases"
        this.f_METHOD_CALL_ADD_TABLES := "addTables"
        this.f_METHOD_CALL_TEMP_MAIN_PATH := "useTemporaryMainPath"
        this.f_METHOD_CALL_MAIN_PATH := "useNormalMainPath"
    }
    jinit_InitDb_0() {
        this.jinit_JObject_0()
        this.initFields_InitDb()
        return this
    }
    jinit_InitDb_1(l_dbConnectionInfo) {
        this.jinit_JObject_0()
        this.initFields_InitDb()
        return this
    }
    setHelper_1(l_anyType) {
        this.f_anyType := l_anyType
    }
    getHelper_0() {
        return this.f_anyType
    }
    getHostName_0() {
        try {
            l_dynamicClass := JR.getClass(this.f_anyType)
            l_method := l_dynamicClass.getMethod_2(this.f_METHOD_CALL_GET_HOST_NAME, JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result
        } catch Any as jcaughtN67858e {
            jcaughtN67858 := JR.caught(jcaughtN67858e)
            if (JR.instanceOf(jcaughtN67858, "Exception")) {
                l_e := jcaughtN67858
            return JNull
            } else {
                throw jcaughtN67858
            }
        }
    }
    addUsers_0() {
        try {
            l_dynamicClass := JR.getClass(this.f_anyType)
            l_method := l_dynamicClass.getMethod_2(this.f_METHOD_CALL_ADD_USERS, JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN68128e {
            jcaughtN68128 := JR.caught(jcaughtN68128e)
            if (JR.instanceOf(jcaughtN68128, "Exception")) {
                l_e := jcaughtN68128
            return false
            } else {
                throw jcaughtN68128
            }
        }
    }
    addDatabases_0() {
        try {
            l_dynamicClass := JR.getClass(this.f_anyType)
            l_method := l_dynamicClass.getMethod_2(this.f_METHOD_CALL_ADD_DATABASES, JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN68403e {
            jcaughtN68403 := JR.caught(jcaughtN68403e)
            if (JR.instanceOf(jcaughtN68403, "Exception")) {
                l_e := jcaughtN68403
            return false
            } else {
                throw jcaughtN68403
            }
        }
    }
    addTables_0() {
        try {
            l_dynamicClass := JR.getClass(this.f_anyType)
            l_method := l_dynamicClass.getMethod_2(this.f_METHOD_CALL_ADD_TABLES, JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN68678e {
            jcaughtN68678 := JR.caught(jcaughtN68678e)
            if (JR.instanceOf(jcaughtN68678, "Exception")) {
                l_e := jcaughtN68678
            return false
            } else {
                throw jcaughtN68678
            }
        }
    }
    useTemporaryMainPath_0() {
        try {
            l_dynamicClass := JR.getClass(this.f_anyType)
            l_method := l_dynamicClass.getMethod_2(this.f_METHOD_CALL_TEMP_MAIN_PATH, JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN68953e {
            jcaughtN68953 := JR.caught(jcaughtN68953e)
            if (JR.instanceOf(jcaughtN68953, "Exception")) {
                l_e := jcaughtN68953
            return false
            } else {
                throw jcaughtN68953
            }
        }
    }
    useNormalMainPath_0() {
        try {
            l_dynamicClass := JR.getClass(this.f_anyType)
            l_method := l_dynamicClass.getMethod_2(this.f_METHOD_CALL_MAIN_PATH, JNull)
            l_result := l_method.invoke_2(this.f_anyType, JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN69228e {
            jcaughtN69228 := JR.caught(jcaughtN69228e)
            if (JR.instanceOf(jcaughtN69228, "Exception")) {
                l_e := jcaughtN69228
            return false
            } else {
                throw jcaughtN69228
            }
        }
    }
}


