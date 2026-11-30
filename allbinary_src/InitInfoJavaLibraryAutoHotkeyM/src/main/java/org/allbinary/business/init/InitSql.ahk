; Generated Code Do Not Modify
; package org.allbinary.business.init

class InitSql extends JObject {
    f_stringUtil := JNull
    f_commonSeps := JNull
    f_sqlTypeStrings := JNull
    f_sqlStrings := JNull
    f_stdUtil := JNull
    f_INSERT := JNull
    f_UPDATE := JNull
    f_databaseConnectionInfoInterface := JNull
    f_userid := JNull
    f_password := JNull
    f_tableName := JNull
    f_conn := JNull
    f_useridAndPassword := false
    f_SUCCESS_SQL_STATEMENT := JNull
    f_FAILED_SQL_STATEMENT := JNull
    f_INIT_SQL := JNull
    f_commonStrings := JNull
    f_EQUAL_QUOTE := JNull
    f_METHOD_GET_ROW := JNull
    f_METHOD_UPDATE_WHERE := JNull
    f_ROW_VALUE_LABEL := JNull
    f_NO_RESULTS_IN_RESULT_SET := JNull
    f_INSERT_END := JNull

    initFields_InitSql() {
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_sqlTypeStrings := SqlTypeStrings.getInstance_0()
        this.f_sqlStrings := SqlStrings.getInstance_0()
        this.f_stdUtil := StdUtil.getInstance_0()
        this.f_INSERT := "insert"
        this.f_UPDATE := "update"
        this.f_SUCCESS_SQL_STATEMENT := "Success`nSQL Statement: "
        this.f_FAILED_SQL_STATEMENT := "Failed`nSQL Statement: "
        this.f_INIT_SQL := "InitSql"
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_EQUAL_QUOTE := "=`""
        this.f_METHOD_GET_ROW := "getRow()"
        this.f_METHOD_UPDATE_WHERE := "updateWhere()"
        this.f_ROW_VALUE_LABEL := "Row Value: "
        this.f_NO_RESULTS_IN_RESULT_SET := "No Results in ResultSet"
        this.f_INSERT_END := "')"
    }
    jinit_InitSql_1(l_databaseConnectionInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_InitSql()
        this.setDatabaseConnectionInfoInterface_1(l_databaseConnectionInfoInterface)
        return this
    }
    setTable_1(l_tableName) {
        this.f_tableName := l_tableName
    }
    setDatabaseConnectionInfoInterface_1(l_databaseConnectionInfoInterface) {
        this.f_databaseConnectionInfoInterface := l_databaseConnectionInfoInterface
    }
    createTable_1(l_tableData) {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Creating Table: ")
            l_stringBuffer.append_1(l_tableData)
            PreLogUtil.put_3(l_stringBuffer.toString_0(), this.f_INIT_SQL, "createTable()")
            this.executeSQLStatement_1(l_tableData)
            return true
        } catch Any as jcaughtN75528e {
            jcaughtN75528 := JR.caught(jcaughtN75528e)
            if (JR.instanceOf(jcaughtN75528, "Exception")) {
                l_e := jcaughtN75528
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_INIT_SQL, "createTable()", l_e)
            }
            return false
            } else {
                throw jcaughtN75528
            }
        }
    }
    dropTable_0() {
        l_sqlStatement := (this.f_sqlStrings.f_DROP_TABLE . this.f_tableName)
        try {
            this.executeSQLStatement_1(l_sqlStatement)
            return true
        } catch Any as jcaughtN76000e {
            jcaughtN76000 := JR.caught(jcaughtN76000e)
            if (JR.instanceOf(jcaughtN76000, "Exception")) {
                l_e := jcaughtN76000
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_INIT_SQL, "dropTables()", l_e)
            }
            return false
            } else {
                throw jcaughtN76000
            }
        }
    }
    getRow_1(l_keysAndValues) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT_ALL_FROM)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        try {
            l_result := JNull
            l_set := l_keysAndValues.keySet_0()
            l_keyArray := l_set.toArray_0()
            l_size := l_keyArray.Length
            l_i := 0
            jforN76560 := true
            while ((jforN76560 ? (jforN76560 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_key := l_keyArray[l_i + 1]
                l_value := JString.newString_1(l_keysAndValues.get_1(l_key))
                l_stringBuffer.append_1(l_key)
                l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
                l_stringBuffer.append_1(this.getValue_1(l_value))
                l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                if ((l_i < JR.i32(l_size - 1))) {
                    l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
                }
            }
            l_sqlStatement := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                PreLogUtil.put_3((this.f_sqlStrings.f_SQL_STATEMENT_LABEL . l_sqlStatement), this.f_INIT_SQL, this.f_METHOD_GET_ROW)
            }
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            l_resultSetMetaData := l_rset.getMetaData_0()
            while (l_rset.next_0()) {
                l_result := this.f_stdUtil.createHashMap_0()
                l_columnCount := l_resultSetMetaData.getColumnCount_0()
                l_index := 1
                jforN77375 := true
                while ((jforN77375 ? (jforN77375 := false, true) : (l_index++, true)) && ((l_index <= l_columnCount))) {
                    l_columnName := l_resultSetMetaData.getColumnName_1(l_index)
                    l_field := l_rset.getString_1(l_columnName)
                    l_result.put_2(l_columnName, l_field)
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    PreLogUtil.put_3((this.f_ROW_VALUE_LABEL . l_result.toString_0()), this.f_INIT_SQL, this.f_METHOD_GET_ROW)
                }
                return l_result
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.put_3(this.f_NO_RESULTS_IN_RESULT_SET, this.f_INIT_SQL, this.f_METHOD_GET_ROW)
            }
            return JNull
        } catch Any as jcaughtN76392e {
            jcaughtN76392 := JR.caught(jcaughtN76392e)
            if (JR.instanceOf(jcaughtN76392, "Exception")) {
                l_e := jcaughtN76392
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4((this.f_FAILED_SQL_STATEMENT . JR.str(l_stringBuffer)), this.f_INIT_SQL, this.f_METHOD_GET_ROW, l_e)
            }
            return JNull
            } else {
                throw jcaughtN76392
            }
        }
    }
    updateWhere_3(l_key, l_value, l_updatedKeyValuePairs) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_UPDATE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_SET)
        try {
            l_columnArray := l_updatedKeyValuePairs.keySet_0().toArray_0()
            l_size := l_columnArray.Length
            l_i := 0
            jforN78382 := true
            while ((jforN78382 ? (jforN78382 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_columnName := l_columnArray[l_i + 1].toString_0()
                l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
                l_stringBuffer.append_1(l_columnName)
                l_stringBuffer.append_1(this.f_EQUAL_QUOTE)
                l_columnValue := l_updatedKeyValuePairs.get_1(l_columnName)
                if ((l_columnValue == JNull)) {
                    l_columnValue := this.f_stringUtil.f_EMPTY_STRING
                } else {
                }
                l_stringBuffer.append_1(this.getValue_1(l_columnValue))
                l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                if ((l_i < JR.i32(l_size - 1))) {
                    l_stringBuffer.append_1(this.f_commonSeps.f_COMMA)
                }
            }
            l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
            l_stringBuffer.append_1(l_key)
            l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
            l_stringBuffer.append_1(this.getValue_1(l_value))
            l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
            l_sqlStatement := l_stringBuffer.toString_0()
            this.executeSQLStatement_1(l_sqlStatement)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                PreLogUtil.put_3((this.f_SUCCESS_SQL_STATEMENT . l_sqlStatement), this.f_INIT_SQL, this.f_METHOD_UPDATE_WHERE)
            }
        } catch Any as jcaughtN78279e {
            jcaughtN78279 := JR.caught(jcaughtN78279e)
            if (JR.instanceOf(jcaughtN78279, "Exception")) {
                l_e := jcaughtN78279
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4((this.f_FAILED_SQL_STATEMENT . JR.str(l_stringBuffer)), this.f_INIT_SQL, this.f_METHOD_UPDATE_WHERE, l_e)
            }
            } else {
                throw jcaughtN78279
            }
        }
    }
    insert_1(l_values) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_INSERT_INTO)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_VALUES)
        try {
            l_size := l_values.size_0()
            l_i := 0
            jforN79791 := true
            while ((jforN79791 ? (jforN79791 := false, true) : (l_i++, true)) && ((l_i < JR.i32(l_size - 1)))) {
                l_value := this.getValue_1(l_values.get_1(l_i))
                l_stringBuffer.append_1(l_value)
                l_stringBuffer.append_1(this.f_sqlStrings.f_SINGLE_QUOTE_COMMA_SEP)
            }
            l_value := this.getValue_1(l_values.get_1(JR.i32(l_values.size_0() - 1)))
            l_stringBuffer.append_1(l_value)
            l_stringBuffer.append_1(this.f_INSERT_END)
            l_sqlStatement := l_stringBuffer.toString_0()
            this.executeSQLStatement_1(l_sqlStatement)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                PreLogUtil.put_3((this.f_SUCCESS_SQL_STATEMENT . l_sqlStatement), this.f_INIT_SQL, this.f_INSERT)
            }
        } catch Any as jcaughtN79737e {
            jcaughtN79737 := JR.caught(jcaughtN79737e)
            if (JR.instanceOf(jcaughtN79737, "Exception")) {
                l_e := jcaughtN79737
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4((this.f_FAILED_SQL_STATEMENT . l_stringBuffer.toString_0()), this.f_INIT_SQL, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN79737
            }
        }
    }
    getValue_1(l_value) {
        if (StringValidationUtil.getInstance_0().isEmpty_1(l_value)) {
            return this.f_stringUtil.f_EMPTY_STRING
        } else {
            return l_value
        }
    }
    executeSQLStatement_1(l_statement) {
        try {
            if ((this.f_conn == JNull)) {
                this.initialize_0()
            }
            l_stmt := this.f_conn.createStatement_0()
            l_stmt.execute_1(l_statement)
            l_rset := l_stmt.getResultSet_0()
            l_stmt.close_0()
            return l_rset
        } catch Any as jcaughtN80775e {
            jcaughtN80775 := JR.caught(jcaughtN80775e)
            if (JR.instanceOf(jcaughtN80775, "SQLException")) {
                l_e := jcaughtN80775
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_INIT_SQL, "executeSQLStatement()", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN80775, "Exception")) {
                l_e := jcaughtN80775
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_INIT_SQL, "executeSQLStatement()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN80775
            }
        }
    }
    createConnection_0() {
        try {
            if ((this.f_useridAndPassword == true)) {
                this.f_conn := DriverManager.getConnection_3(this.f_databaseConnectionInfoInterface.getUrl_0(), this.f_userid, this.f_password)
            } else {
                this.f_conn := DriverManager.getConnection_1(this.f_databaseConnectionInfoInterface.getUrl_0())
            }
        } catch Any as jcaughtN81388e {
            jcaughtN81388 := JR.caught(jcaughtN81388e)
            if (JR.instanceOf(jcaughtN81388, "SQLException")) {
                l_se := jcaughtN81388
            PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_INIT_SQL, "createConnection()", l_se)
            throw JR.throwable(l_se)
            } else {
                throw jcaughtN81388
            }
        }
    }
    initialize_0() {
        try {
            try {
                l_jdbcDriver := this.f_databaseConnectionInfoInterface.getJdbcDriver_0()
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Loading DbConnnectionInfo: ").append_1(JR.getClass(this.f_databaseConnectionInfoInterface).getName_0()).append_1(" Driver: ").append_1(l_jdbcDriver).toString_0(), this.f_INIT_SQL, "initialize()")
                JClass.forName_1(l_jdbcDriver).newInstance_0()
            } catch Any as jcaughtN81725e {
                jcaughtN81725 := JR.caught(jcaughtN81725e)
                if (JR.instanceOf(jcaughtN81725, "Exception")) {
                    l_e := jcaughtN81725
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                    PreLogUtil.putOE_4(("LoadDriver Failed: " . this.f_databaseConnectionInfoInterface.getJdbcDriver_0()), this.f_INIT_SQL, "initialize()", l_e)
                }
                throw JR.throwable(l_e)
                } else {
                    throw jcaughtN81725
                }
            }
            if (((this.f_userid == JNull) && (this.f_password == JNull))) {
                this.f_useridAndPassword := true
            }
            this.createConnection_0()
        } catch Any as jcaughtN81717e {
            jcaughtN81717 := JR.caught(jcaughtN81717e)
            if (JR.instanceOf(jcaughtN81717, "Exception")) {
                l_se := jcaughtN81717
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this.f_INIT_SQL, "initialize()", l_se)
            }
            throw JR.throwable(l_se)
            } else {
                throw jcaughtN81717
            }
        }
    }
    getDatabaseConnectionInfoInterface_0() {
        return this.f_databaseConnectionInfoInterface
    }
}


