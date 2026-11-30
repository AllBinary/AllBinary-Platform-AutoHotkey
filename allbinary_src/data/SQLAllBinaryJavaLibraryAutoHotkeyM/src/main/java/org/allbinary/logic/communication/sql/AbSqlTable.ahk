; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbSqlTable extends AbSqlBasic {
    f_logUtil := JNull
    f_tableName := JNull
    f_METHOD_CREATED_TABLE := JNull
    f_METHOD_DROP_TABLE := JNull
    f_TABLE_CREATION_SUCCESS := JNull
    f_DROPPED_SUCCESS := JNull

    initFields_AbSqlTable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_METHOD_CREATED_TABLE := "createTable()"
        this.f_METHOD_DROP_TABLE := "dropTable()"
        this.f_TABLE_CREATION_SUCCESS := "Table Creation Successful: "
        this.f_DROPPED_SUCCESS := " Dropped Successfully"
    }
    jinit_AbSqlTable_1(l_databaseConnectionInfoInterface) {
        this.jinit_AbSqlBasic_1(l_databaseConnectionInfoInterface)
        this.initFields_AbSqlTable()
        return this
    }
    setTableName_1(l_tableName) {
        this.f_tableName := l_tableName
    }
    getTableName_0() {
        return this.f_tableName
    }
    createTable_1(l_data) {
        try {
            this.executeSQLStatement_1(l_data)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((((this.f_TABLE_CREATION_SUCCESS . this.f_tableName) . " with statement: ") . l_data), this, this.f_METHOD_CREATED_TABLE)
            }
            return (this.f_tableName . this.f_sqlStrings.f_CREATE_RETURN)
        } catch Any as jcaughtN70954e {
            jcaughtN70954 := JR.caught(jcaughtN70954e)
            if (JR.instanceOf(jcaughtN70954, "Exception")) {
                l_e := jcaughtN70954
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4(((("Table Creation Failed: " . this.f_tableName) . " with statement: ") . l_data), this, this.f_METHOD_CREATED_TABLE, l_e)
            }
            return (("Failed to Create " . this.f_tableName) . " table.")
            } else {
                throw jcaughtN70954
            }
        }
    }
    dropTable_0() {
        l_sqlStatement := (this.f_sqlStrings.f_DROP_TABLE . this.f_tableName)
        try {
            this.executeSQLStatement_1(l_sqlStatement)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((JR.str(this.f_SUCCESS_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_DROP_TABLE)
            }
            return (this.f_tableName . this.f_DROPPED_SUCCESS)
        } catch Any as jcaughtN71514e {
            jcaughtN71514 := JR.caught(jcaughtN71514e)
            if (JR.instanceOf(jcaughtN71514, "Exception")) {
                l_e := jcaughtN71514
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_DROP_TABLE, l_e)
            }
            return (("Failed to Drop " . this.f_tableName) . " table.")
            } else {
                throw jcaughtN71514
            }
        }
    }
}


