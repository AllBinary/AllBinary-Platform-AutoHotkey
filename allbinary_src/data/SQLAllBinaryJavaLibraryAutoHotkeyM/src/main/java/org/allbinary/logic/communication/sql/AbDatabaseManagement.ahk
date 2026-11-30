; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbDatabaseManagement extends AbSqlBean {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_sqlCommandLog := JNull
    f_GRANT_ALL := JNull
    f_DOT_STAR := JNull
    f_TO := JNull
    f_AT_LOCALHOST := JNull
    f_IDENTIFIED_BY := JNull
    f_WITH_GRANT_OPTION := JNull
    f_FAILED := JNull
    f_GET_HOST_NAME := JNull
    f_METHOD_ADD_USER := JNull
    f_METHOD_ADD_USERS := JNull
    f_METHOD_ADD_DB := JNull
    f_METHOD_ADD_DATABASES := JNull
    f_METHOD_ADD_TABLES := JNull
    f_UNABLE_TO_CREATE_USER := JNull
    f_UNABLE_TO_CREATE_DATABASE := JNull
    f_UNABLE_TO_CREATE_TABLES := JNull
    f_ADD_TABLES_RESULTS_LABEL := JNull

    initFields_AbDatabaseManagement() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_sqlCommandLog := StringMaker().jinit_StringMaker_0()
        this.f_GRANT_ALL := "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "
        this.f_DOT_STAR := ".*"
        this.f_TO := " TO "
        this.f_AT_LOCALHOST := "@localhost"
        this.f_IDENTIFIED_BY := " IDENTIFIED BY '"
        this.f_WITH_GRANT_OPTION := "' WITH GRANT OPTION"
        this.f_FAILED := "Failed"
        this.f_GET_HOST_NAME := "getHostName()"
        this.f_METHOD_ADD_USER := "addUser()"
        this.f_METHOD_ADD_USERS := "addUsers()"
        this.f_METHOD_ADD_DB := "addDb()"
        this.f_METHOD_ADD_DATABASES := "addDatabases()"
        this.f_METHOD_ADD_TABLES := "addTables()"
        this.f_UNABLE_TO_CREATE_USER := "Unable to Create User: "
        this.f_UNABLE_TO_CREATE_DATABASE := "Unable to Create Database: "
        this.f_UNABLE_TO_CREATE_TABLES := "Unable to Create Tables"
        this.f_ADD_TABLES_RESULTS_LABEL := "Add Table Results: "
    }
    jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface(l_databaseConnectionInfoInterface) {
        this.jinit_AbSqlBean_1(l_databaseConnectionInfoInterface)
        this.initFields_AbDatabaseManagement()
        return this
    }
    jinit_AbDatabaseManagement_1_DbConnectionInfo(l_connectionInfo) {
        this.jinit_AbSqlBean_1(l_connectionInfo)
        this.initFields_AbDatabaseManagement()
        return this
    }
    getHostName_0() {
        try {
            l_addr := InetAddress.getLocalHost_0()
            return l_addr.getHostName_0()
        } catch Any as jcaughtN71339e {
            jcaughtN71339 := JR.caught(jcaughtN71339e)
            if (JR.instanceOf(jcaughtN71339, "Exception")) {
                l_e := jcaughtN71339
            this.f_logUtil.put_4(this.f_FAILED, this, this.f_GET_HOST_NAME, l_e)
            return JNull
            } else {
                throw jcaughtN71339
            }
        }
    }
    addDbUser_4(l_hostName, l_db, l_userName, l_password) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_GRANT_ALL)
        l_stringBuffer.append_1(l_db)
        l_stringBuffer.append_1(this.f_DOT_STAR)
        l_stringBuffer.append_1(this.f_TO)
        l_stringBuffer.append_1(l_userName)
        l_stringBuffer.append_1(l_hostName)
        l_stringBuffer.append_1(this.f_IDENTIFIED_BY)
        l_stringBuffer.append_1(l_password)
        l_stringBuffer.append_1(this.f_WITH_GRANT_OPTION)
        l_sqlStatement := l_stringBuffer.toString_0()
        this.f_sqlCommandLog.append_1(l_sqlStatement)
        this.f_sqlCommandLog.append_1(this.f_commonSeps.f_NEW_LINE)
        super.executeSQLStatement_1(l_sqlStatement)
        return true
    }
    addDbUser_3(l_db, l_userName, l_password) {
        try {
            this.addDbUser_4(this.f_AT_LOCALHOST, l_db, l_userName, l_password)
            l_hostName := this.getHostName_0()
            if ((l_hostName != JNull)) {
                this.addDbUser_4(l_hostName, l_db, l_userName, l_password)
            }
            return true
        } catch Any as jcaughtN72143e {
            jcaughtN72143 := JR.caught(jcaughtN72143e)
            if (JR.instanceOf(jcaughtN72143, "Exception")) {
                l_e := jcaughtN72143
            this.f_logUtil.put_4((this.f_UNABLE_TO_CREATE_USER . l_userName), this, this.f_METHOD_ADD_USER, l_e)
            return false
            } else {
                throw jcaughtN72143
            }
        }
    }
    addDb_1(l_db) {
        try {
            l_sqlStatement := (this.f_sqlStrings.f_CREATE_DATABASE . l_db)
            this.f_sqlCommandLog.append_1(l_sqlStatement)
            this.f_sqlCommandLog.append_1(this.f_commonSeps.f_NEW_LINE)
            super.executeSQLStatement_1(l_sqlStatement)
            return true
        } catch Any as jcaughtN72522e {
            jcaughtN72522 := JR.caught(jcaughtN72522e)
            if (JR.instanceOf(jcaughtN72522, "Exception")) {
                l_e := jcaughtN72522
            this.f_logUtil.put_4((this.f_UNABLE_TO_CREATE_DATABASE . l_db), this, this.f_METHOD_ADD_DB, l_e)
            return false
            } else {
                throw jcaughtN72522
            }
        }
    }
    jinit_AbDatabaseManagement_1(a1) {
        if (JR.isA(a1, "DatabaseConnectionInfoInterface"))
            return this.jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface(a1)
        if (JR.isA(a1, "DbConnectionInfo"))
            return this.jinit_AbDatabaseManagement_1_DbConnectionInfo(a1)
        return this.jinit_AbDatabaseManagement_1_DatabaseConnectionInfoInterface(a1)
    }
}


