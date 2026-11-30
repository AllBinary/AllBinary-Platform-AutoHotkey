; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbSqlBasic extends JObject {
    f_logUtil := JNull
    f_sqlConnectionPool := JNull
    f_databaseConnectionInfoInterface := JNull
    f_connectAttemptCounter := 0
    f_conn := JNull
    f_stringUtil := JNull
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_stdUtil := JNull
    f_sqlTypeStrings := JNull
    f_sqlStrings := JNull
    f_INSERT := JNull
    f_UPDATE := JNull
    f_FAILED_SQL_STATEMENT := JNull
    f_SUCCESS_SQL_STATEMENT := JNull
    f_METHOD_EXECUTED_SQL_STATEMENT := JNull
    f_METHOD_CREATE := JNull
    f_DATABASE_CREATED_LABEL := JNull
    f_DATABASE_CREATION_FAILED_LABEL := JNull
    f_SQL_CONNECTION_FAILED := JNull
    f_SQL_CONNECTION_RETRYING := JNull
    f_SQL_CONNECTION_RETRY := JNull
    f_METHOD_CREATE_CONNECTION := JNull
    f_METHOD_INITIALIZE := JNull
    f_LOAD_JDBC_DRIVER_FAILED_LABEL := JNull

    initFields_AbSqlBasic() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_sqlConnectionPool := SqlConnectionPool.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_stdUtil := StdUtil.getInstance_0()
        this.f_sqlTypeStrings := SqlTypeStrings.getInstance_0()
        this.f_sqlStrings := SqlStrings.getInstance_0()
        this.f_INSERT := "insert"
        this.f_UPDATE := "update"
        this.f_FAILED_SQL_STATEMENT := "Failed`nSQL Statement: "
        this.f_SUCCESS_SQL_STATEMENT := "Success`nSQL Statement: "
        this.f_METHOD_EXECUTED_SQL_STATEMENT := "executedSQLStatement"
        this.f_METHOD_CREATE := "create"
        this.f_DATABASE_CREATED_LABEL := "Database Created: "
        this.f_DATABASE_CREATION_FAILED_LABEL := "Database Creation Failed: "
        this.f_SQL_CONNECTION_FAILED := "SQL Connection Failed"
        this.f_SQL_CONNECTION_RETRYING := "SQL Connection Retrying"
        this.f_SQL_CONNECTION_RETRY := "SQL Connection Retry"
        this.f_METHOD_CREATE_CONNECTION := "createConnection()"
        this.f_METHOD_INITIALIZE := "initialize"
        this.f_LOAD_JDBC_DRIVER_FAILED_LABEL := "Load JDBC Driver Failed: "
    }
    jinit_AbSqlBasic_1(l_databaseConnectionInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_AbSqlBasic()
        this.f_databaseConnectionInfoInterface := l_databaseConnectionInfoInterface
        this.f_connectAttemptCounter := 0
        this.f_conn := JNull
        return this
    }
    executeSQLStatement_1(l_statement) {
        try {
            this.initialize_0()
            l_stmt := this.f_conn.createStatement_0()
            l_stmt.execute_1(l_statement)
            l_rset := l_stmt.getResultSet_0()
            l_stmt.close_0()
            l_tempConnection := this.f_conn
            this.f_conn := JNull
            this.f_sqlConnectionPool.add_2(this.getDatabaseConnectionInfoInterface_0().getUrl_0(), l_tempConnection)
            return l_rset
        } catch Any as jcaughtN76138e {
            jcaughtN76138 := JR.caught(jcaughtN76138e)
            if (JR.instanceOf(jcaughtN76138, "SQLException")) {
                l_e := jcaughtN76138
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT . l_statement), this, this.f_METHOD_EXECUTED_SQL_STATEMENT, l_e)
            }
            this.f_conn.close_0()
            this.f_conn := JNull
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN76138
            }
        }
    }
    create_1(l_databaseName) {
        try {
            this.executeSQLStatement_1((this.f_sqlStrings.f_CREATE_DATABASE . l_databaseName))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((this.f_DATABASE_CREATED_LABEL . l_databaseName), this, this.f_METHOD_CREATE)
            }
            return (l_databaseName . this.f_sqlStrings.f_CREATE_RETURN)
        } catch Any as jcaughtN76735e {
            jcaughtN76735 := JR.caught(jcaughtN76735e)
            if (JR.instanceOf(jcaughtN76735, "Exception")) {
                l_e := jcaughtN76735
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_DATABASE_CREATION_FAILED_LABEL . l_databaseName), this, this.f_METHOD_CREATE, l_e)
            }
            return (this.f_DATABASE_CREATION_FAILED_LABEL . l_databaseName)
            } else {
                throw jcaughtN76735
            }
        }
    }
    createConnection_0() {
        try {
            this.f_conn := this.f_sqlConnectionPool.get_1(this.getDatabaseConnectionInfoInterface_0().getUrl_0())
        } catch Any as jcaughtN77209e {
            jcaughtN77209 := JR.caught(jcaughtN77209e)
            if (JR.instanceOf(jcaughtN77209, "SQLException")) {
                l_se := jcaughtN77209
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_SQL_CONNECTION_RETRYING, this, this.f_METHOD_CREATE_CONNECTION, l_se)
            }
            try {
                JThread.currentThread_0().sleep_1(2000)
                if ((this.f_connectAttemptCounter < 10)) {
                    this.f_connectAttemptCounter++
                    this.initialize_0()
                }
            } catch Any as jcaughtN77412e {
                jcaughtN77412 := JR.caught(jcaughtN77412e)
                if (JR.instanceOf(jcaughtN77412, "Exception")) {
                    l_e := jcaughtN77412
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                    this.f_logUtil.put_4((this.f_SQL_CONNECTION_RETRY . l_se.getMessage_0()), this, this.f_METHOD_CREATE_CONNECTION, l_e)
                }
                } else {
                    throw jcaughtN77412
                }
            }
            } else {
                throw jcaughtN77209
            }
        }
    }
    initialize_0() {
        try {
            if (true) {
                try {
                    l_loader := JThread.currentThread_0().getContextClassLoader_0()
                    l_jdbcDriverClass := l_loader.loadClass_1(this.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0())
                    l_jdbcDriverClass.newInstance_0()
                } catch Any as jcaughtN77770e {
                    jcaughtN77770 := JR.caught(jcaughtN77770e)
                    if (JR.instanceOf(jcaughtN77770, "Exception")) {
                        l_e := jcaughtN77770
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                        this.f_logUtil.put_4((this.f_LOAD_JDBC_DRIVER_FAILED_LABEL . this.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0()), this, this.f_METHOD_INITIALIZE, l_e)
                    }
                    } else {
                        throw jcaughtN77770
                    }
                }
            }
            this.createConnection_0()
        } catch Any as jcaughtN77753e {
            jcaughtN77753 := JR.caught(jcaughtN77753e)
            if (JR.instanceOf(jcaughtN77753, "Exception")) {
                l_se := jcaughtN77753
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_SQL_CONNECTION_FAILED, this, this.f_METHOD_INITIALIZE, l_se)
            }
            } else {
                throw jcaughtN77753
            }
        }
    }
    getDatabaseConnectionInfoInterface_0() {
        return this.f_databaseConnectionInfoInterface
    }
    setDatabaseConnectionInfoInterface_1(l_databaseConnectionInfoInterface) {
        this.f_databaseConnectionInfoInterface := l_databaseConnectionInfoInterface
    }
}


