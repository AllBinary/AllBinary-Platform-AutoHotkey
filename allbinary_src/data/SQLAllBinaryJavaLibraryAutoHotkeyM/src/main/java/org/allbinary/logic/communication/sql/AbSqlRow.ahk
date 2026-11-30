; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbSqlRow extends AbSqlColumn {
    f_logUtil := JNull
    f_EQUAL_QUOTE := JNull
    f_ESCAPE_QUOTES := JNull
    f_GET_ROW := JNull
    f_METHOD_GET_ROW := JNull
    f_METHOD_GET_ROWS := JNull
    f_METHOD_GET_ALL_ROWS := JNull
    f_METHOD_UPDATE_WHERE := JNull
    f_METHOD_GET_ROWS_WHERE_BETWEEN := JNull
    f_METHOD_DELETE_WHERE := JNull
    f_ROW_VALUE_LABEL := JNull
    f_ROW_VALUES_LABEL := JNull
    f_NO_RESULTS_IN_RESULT_SET := JNull
    f_COLUMN_NAME_LABEL := JNull
    f_INSERT_END := JNull

    initFields_AbSqlRow() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_EQUAL_QUOTE := "=`""
        this.f_ESCAPE_QUOTES := "\`""
        this.f_GET_ROW := "Row Value: "
        this.f_METHOD_GET_ROW := "getRow()"
        this.f_METHOD_GET_ROWS := "getRows()"
        this.f_METHOD_GET_ALL_ROWS := "getAllRows()"
        this.f_METHOD_UPDATE_WHERE := "updateWhere()"
        this.f_METHOD_GET_ROWS_WHERE_BETWEEN := "getRowsWhereBetween()"
        this.f_METHOD_DELETE_WHERE := "deleteWhere()"
        this.f_ROW_VALUE_LABEL := "Row Value: "
        this.f_ROW_VALUES_LABEL := "Row Values: "
        this.f_NO_RESULTS_IN_RESULT_SET := "No Results in ResultSet"
        this.f_COLUMN_NAME_LABEL := "columnName: "
        this.f_INSERT_END := "')"
    }
    jinit_AbSqlRow_1(l_databaseConnectionInfoInterface) {
        this.jinit_AbSqlColumn_1(l_databaseConnectionInfoInterface)
        this.initFields_AbSqlRow()
        return this
    }
    getValue_1(l_value) {
        if (StringValidationUtil.getInstance_0().isEmpty_1(l_value)) {
            return this.f_stringUtil.f_EMPTY_STRING
        } else {
            return l_value
        }
    }
    updateWhere_3(l_key, l_value, l_updatedKeyValuePairs) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_UPDATE)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_SET)
        try {
            l_keyArray := l_updatedKeyValuePairs.keySet_0().toArray_0()
            l_size := l_keyArray.Length
            l_i := 0
            jforN72693 := true
            while ((jforN72693 ? (jforN72693 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_columnName := l_keyArray[l_i + 1].toString_0()
                l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
                l_stringBuffer.append_1(l_columnName)
                l_stringBuffer.append_1(this.f_EQUAL_QUOTE)
                l_columnValue := l_updatedKeyValuePairs.get_1(l_columnName)
                if ((l_columnValue == JNull)) {
                    l_columnValue := this.f_stringUtil.f_EMPTY_STRING
                } else {
                    l_columnValue := Replace().jinit_Replace_2(this.f_sqlStrings.f_CLOSE_QUOTE, this.f_ESCAPE_QUOTES).all_1(l_columnValue)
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
                this.f_logUtil.putF_3((JR.str(this.f_SUCCESS_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_UPDATE_WHERE)
            }
        } catch Any as jcaughtN72576e {
            jcaughtN72576 := JR.caught(jcaughtN72576e)
            if (JR.instanceOf(jcaughtN72576, "Exception")) {
                l_e := jcaughtN72576
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT + l_stringBuffer), this, this.f_METHOD_UPDATE_WHERE, l_e)
            }
            } else {
                throw jcaughtN72576
            }
        }
    }
    updateWhere_2(l_whereKeyValuePairs, l_updatedKeyValuePairs) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_UPDATE)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_SET)
        try {
            l_keyArray := l_updatedKeyValuePairs.keySet_0().toArray_0()
            l_size := l_keyArray.Length
            l_i := 0
            jforN74278 := true
            while ((jforN74278 ? (jforN74278 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_columnName := l_keyArray[l_i + 1].toString_0()
                l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
                l_stringBuffer.append_1(l_columnName)
                l_stringBuffer.append_1(this.f_EQUAL_QUOTE)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_COLUMN_NAME_LABEL . l_columnName), this, this.f_METHOD_UPDATE_WHERE)
                }
                l_columnValue := l_updatedKeyValuePairs.get_1(l_columnName)
                if ((l_columnValue == JNull)) {
                    l_columnValue := this.f_stringUtil.f_EMPTY_STRING
                } else {
                    l_columnValue := Replace().jinit_Replace_2(this.f_sqlStrings.f_CLOSE_QUOTE, this.f_ESCAPE_QUOTES).all_1(l_columnValue)
                }
                l_stringBuffer.append_1(this.getValue_1(l_columnValue))
                l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                if ((l_i < JR.i32(l_size - 1))) {
                    l_stringBuffer.append_1(this.f_commonSeps.f_COMMA)
                }
            }
            l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
            l_set := l_whereKeyValuePairs.keySet_0()
            l_keyArray2 := l_set.toArray_0()
            l_size2 := l_keyArray2.Length
            l_i := 0
            jforN75227 := true
            while ((jforN75227 ? (jforN75227 := false, true) : (l_i++, true)) && ((l_i < l_size2))) {
                l_key := l_keyArray2[l_i + 1]
                l_value := l_whereKeyValuePairs.get_1(l_key)
                if (true) {
                    l_stringBuffer.append_1(l_key)
                    l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
                    l_stringBuffer.append_1(this.getValue_1(l_value))
                    l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                    if ((l_i < JR.i32(l_size2 - 1))) {
                        l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
                    }
                }
            }
            l_sqlStatement := l_stringBuffer.toString_0()
            this.executeSQLStatement_1(l_sqlStatement)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((JR.str(this.f_SUCCESS_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_UPDATE_WHERE)
            }
        } catch Any as jcaughtN74161e {
            jcaughtN74161 := JR.caught(jcaughtN74161e)
            if (JR.instanceOf(jcaughtN74161, "Exception")) {
                l_e := jcaughtN74161
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT + l_stringBuffer), this, this.f_METHOD_UPDATE_WHERE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74161
            }
        }
    }
    deleteWhere_2(l_key, l_value) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_DELETE)
        l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        l_stringBuffer.append_1(l_key)
        l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
        l_stringBuffer.append_1(l_value)
        l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
        try {
            l_sqlStatement := l_stringBuffer.toString_0()
            this.executeSQLStatement_1(l_sqlStatement)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((JR.str(this.f_SUCCESS_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_DELETE_WHERE)
            }
        } catch Any as jcaughtN76517e {
            jcaughtN76517 := JR.caught(jcaughtN76517e)
            if (JR.instanceOf(jcaughtN76517, "Exception")) {
                l_e := jcaughtN76517
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_stringBuffer.toString_0()), this, this.f_METHOD_DELETE_WHERE, l_e)
            }
            } else {
                throw jcaughtN76517
            }
        }
    }
    deleteWhere_1(l_keysAndValues) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_DELETE)
        l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        try {
            l_set := l_keysAndValues.keySet_0()
            l_keyArray := l_set.toArray_0()
            l_size := l_keyArray.Length
            l_i := 0
            jforN77349 := true
            while ((jforN77349 ? (jforN77349 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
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
            this.executeSQLStatement_1(l_sqlStatement)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((JR.str(this.f_SUCCESS_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_DELETE_WHERE)
            }
        } catch Any as jcaughtN77190e {
            jcaughtN77190 := JR.caught(jcaughtN77190e)
            if (JR.instanceOf(jcaughtN77190, "Exception")) {
                l_e := jcaughtN77190
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_stringBuffer.toString_0()), this, this.f_METHOD_DELETE_WHERE, l_e)
            }
            } else {
                throw jcaughtN77190
            }
        }
    }
    insert_1(l_values) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_INSERT_INTO)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_VALUES)
        try {
            l_i := 0
            jforN78413 := true
            while ((jforN78413 ? (jforN78413 := false, true) : (l_i++, true)) && ((l_i < JR.i32(l_values.size_0() - 1)))) {
                l_value := this.getValue_1(l_values.get_1(l_i))
                l_value := Replace().jinit_Replace_2(this.f_sqlStrings.f_ESCAPE, this.f_sqlStrings.f_DOUBLE_ESCAPE).all_1(l_value)
                l_stringBuffer.append_1(l_value)
                l_stringBuffer.append_1(this.f_sqlStrings.f_SINGLE_QUOTE_COMMA_SEP)
            }
            l_value := this.getValue_1(l_values.get_1(JR.i32(l_values.size_0() - 1)))
            l_value := Replace().jinit_Replace_2(this.f_sqlStrings.f_ESCAPE, this.f_sqlStrings.f_DOUBLE_ESCAPE).all_1(l_value)
            l_stringBuffer.append_1(l_value)
            l_stringBuffer.append_1(this.f_INSERT_END)
            l_sqlStatement := l_stringBuffer.toString_0()
            this.executeSQLStatement_1(l_sqlStatement)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((JR.str(this.f_SUCCESS_SQL_STATEMENT) . l_sqlStatement), this, this.f_INSERT)
            }
        } catch Any as jcaughtN78405e {
            jcaughtN78405 := JR.caught(jcaughtN78405e)
            if (JR.instanceOf(jcaughtN78405, "Exception")) {
                l_e := jcaughtN78405
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_stringBuffer.toString_0()), this, this.f_INSERT, l_e)
            }
            } else {
                throw jcaughtN78405
            }
        }
    }
    getRow_1(l_keysAndValues) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT_ALL_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        try {
            l_result := JNull
            l_set := l_keysAndValues.keySet_0()
            l_keyArray := l_set.toArray_0()
            l_size := l_keyArray.Length
            l_index := 0
            jforN79771 := true
            while ((jforN79771 ? (jforN79771 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_key := l_keyArray[l_index + 1]
                l_value := JString.newString_1(l_keysAndValues.get_1(l_key))
                l_stringBuffer.append_1(l_key)
                l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
                l_stringBuffer.append_1(this.getValue_1(l_value))
                l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                if ((l_index < JR.i32(l_size - 1))) {
                    l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
                }
            }
            l_sqlStatement := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((this.f_sqlStrings.f_SQL_STATEMENT_LABEL . l_sqlStatement), this, this.f_METHOD_GET_ROW)
            }
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            l_resultSetMetaData := l_rset.getMetaData_0()
            while (l_rset.next_0()) {
                l_result := this.f_stdUtil.createHashMap_0()
                l_columnCount := l_resultSetMetaData.getColumnCount_0()
                l_index := 1
                jforN80619 := true
                while ((jforN80619 ? (jforN80619 := false, true) : (l_index++, true)) && ((l_index <= l_columnCount))) {
                    l_columnName := l_resultSetMetaData.getColumnName_1(l_index)
                    l_field := l_rset.getString_1(l_columnName)
                    l_result.put_2(l_columnName, l_field)
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_ROW_VALUE_LABEL . l_result.toString_0()), this, this.f_METHOD_GET_ROW)
                }
                return l_result
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.putF_3(this.f_NO_RESULTS_IN_RESULT_SET, this, this.f_METHOD_GET_ROW)
            }
            return JNull
        } catch Any as jcaughtN79582e {
            jcaughtN79582 := JR.caught(jcaughtN79582e)
            if (JR.instanceOf(jcaughtN79582, "Exception")) {
                l_e := jcaughtN79582
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT + l_stringBuffer), this, this.f_METHOD_GET_ROW, l_e)
            }
            return JNull
            } else {
                throw jcaughtN79582
            }
        }
    }
    getRows_1(l_keysAndValues) {
        return this.getRows_2(l_keysAndValues, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    getRows_2(l_keysAndValues, l_more) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT_ALL_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        try {
            l_rows := BasicArrayListD().jinit_BasicArrayListD_0()
            l_set := l_keysAndValues.keySet_0()
            l_keyArray := l_set.toArray_0()
            l_size := l_keyArray.Length
            l_index := 0
            jforN81835 := true
            while ((jforN81835 ? (jforN81835 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_key := l_keyArray[l_index + 1]
                l_value := JString.newString_1(l_keysAndValues.get_1(l_key))
                l_stringBuffer.append_1(l_key)
                l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
                l_stringBuffer.append_1(this.getValue_1(l_value))
                l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                if ((l_index < JR.i32(l_size - 1))) {
                    l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((this.f_sqlStrings.f_SQL_STATEMENT_LABEL . JR.str(l_stringBuffer)), this, this.f_METHOD_GET_ROWS)
            }
            l_stringBuffer.append_1(l_more)
            l_sqlStatement := l_stringBuffer.toString_0()
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            l_resultSetMetaData := l_rset.getMetaData_0()
            while (l_rset.next_0()) {
                l_result := this.f_stdUtil.createHashMap_0()
                l_columnCount := l_resultSetMetaData.getColumnCount_0()
                l_index := 1
                jforN82738 := true
                while ((jforN82738 ? (jforN82738 := false, true) : (l_index++, true)) && ((l_index <= l_columnCount))) {
                    l_columnName := l_resultSetMetaData.getColumnName_1(l_index)
                    l_field := l_rset.getString_1(l_columnName)
                    l_result.put_2(l_columnName, l_field)
                }
                l_resultAsString := l_result.toString_0()
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_GET_ROW . l_resultAsString), this, this.f_METHOD_GET_ROWS)
                }
                l_rows.add_1(l_result)
            }
            return l_rows
        } catch Any as jcaughtN81630e {
            jcaughtN81630 := JR.caught(jcaughtN81630e)
            if (JR.instanceOf(jcaughtN81630, "Exception")) {
                l_e := jcaughtN81630
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT + l_stringBuffer), this, this.f_METHOD_GET_ROWS, l_e)
            }
            return JNull
            } else {
                throw jcaughtN81630
            }
        }
    }
    getAllRows_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT_ALL_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((this.f_sqlStrings.f_SQL_STATEMENT_LABEL . JR.str(l_stringBuffer)), this, this.f_METHOD_GET_ALL_ROWS)
            }
            l_rows := BasicArrayListD().jinit_BasicArrayListD_0()
            l_sqlStatement := l_stringBuffer.toString_0()
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            l_resultSetMetaData := l_rset.getMetaData_0()
            while (l_rset.next_0()) {
                l_result := this.f_stdUtil.createHashMap_0()
                l_columnCount := l_resultSetMetaData.getColumnCount_0()
                l_index := 1
                jforN84042 := true
                while ((jforN84042 ? (jforN84042 := false, true) : (l_index++, true)) && ((l_index <= l_columnCount))) {
                    l_columnName := l_resultSetMetaData.getColumnName_1(l_index)
                    l_field := l_rset.getString_1(l_columnName)
                    l_result.put_2(l_columnName, l_field)
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_ROW_VALUES_LABEL . l_result.toString_0()), this, this.f_METHOD_GET_ALL_ROWS)
                }
                l_rows.add_1(l_result)
            }
            return l_rows
        } catch Any as jcaughtN83594e {
            jcaughtN83594 := JR.caught(jcaughtN83594e)
            if (JR.instanceOf(jcaughtN83594, "Exception")) {
                l_e := jcaughtN83594
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT + l_stringBuffer), this, this.f_METHOD_GET_ALL_ROWS, l_e)
            }
            return JNull
            } else {
                throw jcaughtN83594
            }
        }
    }
    getRowsWhereBetween_4(l_whereKeyValuePairs, l_betweenColumn, l_smallest, l_largest) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT_ALL_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        try {
            l_rows := BasicArrayListD().jinit_BasicArrayListD_0()
            l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
            l_set := l_whereKeyValuePairs.keySet_0()
            l_key := JNull
            l_value := JNull
            l_keyArray := l_set.toArray_0()
            l_size := l_keyArray.Length
            l_index := 0
            jforN85102 := true
            while ((jforN85102 ? (jforN85102 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_key := l_keyArray[l_index + 1]
                l_value := l_whereKeyValuePairs.get_1(l_key)
                l_stringBuffer.append_1(l_key)
                l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
                l_stringBuffer.append_1(this.getValue_1(l_value))
                l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
            }
            l_stringBuffer.append_1(l_betweenColumn)
            l_stringBuffer.append_1(this.f_sqlStrings.f_MORE_THAN_QUOTE)
            l_stringBuffer.append_1(l_smallest)
            l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
            l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
            l_stringBuffer.append_1(l_betweenColumn)
            l_stringBuffer.append_1(this.f_sqlStrings.f_LESS_THAN_QUOTE)
            l_stringBuffer.append_1(l_largest)
            l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
            l_sqlStatement := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((this.f_sqlStrings.f_SQL_STATEMENT_LABEL . l_sqlStatement), this, this.f_METHOD_GET_ROWS_WHERE_BETWEEN)
            }
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            l_resultSetMetaData := l_rset.getMetaData_0()
            l_result := JNull
            l_columnNames := JNull
            l_columnCount := 0
            l_columnName := JNull
            l_field := JNull
            while (l_rset.next_0()) {
                l_result := this.f_stdUtil.createHashMap_0()
                l_columnNames := BasicArrayListD().jinit_BasicArrayListD_0()
                l_columnCount := l_resultSetMetaData.getColumnCount_0()
                l_index := 1
                jforN86344 := true
                while ((jforN86344 ? (jforN86344 := false, true) : (l_index++, true)) && ((l_index <= l_columnCount))) {
                    l_columnName := l_resultSetMetaData.getColumnName_1(l_index)
                    l_field := l_rset.getString_1(l_columnName)
                    l_result.put_2(l_columnName, l_field)
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_ROW_VALUE_LABEL . l_result.toString_0()), this, this.f_METHOD_GET_ROWS_WHERE_BETWEEN)
                }
                l_rows.add_1(l_result)
            }
            return l_rows
        } catch Any as jcaughtN84801e {
            jcaughtN84801 := JR.caught(jcaughtN84801e)
            if (JR.instanceOf(jcaughtN84801, "Exception")) {
                l_e := jcaughtN84801
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT + l_stringBuffer), this, this.f_METHOD_GET_ROWS_WHERE_BETWEEN, l_e)
            }
            return JNull
            } else {
                throw jcaughtN84801
            }
        }
    }
    getRowsWhereBetween_3(l_betweenColumn, l_smallest, l_largest) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT_ALL_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        try {
            l_rows := BasicArrayListD().jinit_BasicArrayListD_0()
            l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
            l_stringBuffer.append_1(l_betweenColumn)
            l_stringBuffer.append_1(this.f_sqlStrings.f_MORE_THAN_QUOTE)
            l_stringBuffer.append_1(l_smallest)
            l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
            l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
            l_stringBuffer.append_1(l_betweenColumn)
            l_stringBuffer.append_1(this.f_sqlStrings.f_LESS_THAN_QUOTE)
            l_stringBuffer.append_1(l_largest)
            l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
            l_sqlStatement := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3((this.f_sqlStrings.f_SQL_STATEMENT_LABEL . l_sqlStatement), this, this.f_METHOD_GET_ROWS_WHERE_BETWEEN)
            }
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            l_resultSetMetaData := l_rset.getMetaData_0()
            l_columnName := JNull
            l_field := JNull
            l_result := JNull
            l_columnNames := JNull
            l_columnCount := 0
            while (l_rset.next_0()) {
                l_result := this.f_stdUtil.createHashMap_0()
                l_columnNames := BasicArrayListD().jinit_BasicArrayListD_0()
                l_columnCount := l_resultSetMetaData.getColumnCount_0()
                l_index := 1
                jforN88126 := true
                while ((jforN88126 ? (jforN88126 := false, true) : (l_index++, true)) && ((l_index <= l_columnCount))) {
                    l_columnName := l_resultSetMetaData.getColumnName_1(l_index)
                    l_field := l_rset.getString_1(l_columnName)
                    l_result.put_2(l_columnName, l_field)
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3((this.f_ROW_VALUE_LABEL . l_result.toString_0()), this, this.f_METHOD_GET_ROWS_WHERE_BETWEEN)
                }
                l_rows.add_1(l_result)
            }
            return l_rows
        } catch Any as jcaughtN87169e {
            jcaughtN87169 := JR.caught(jcaughtN87169e)
            if (JR.instanceOf(jcaughtN87169, "Exception")) {
                l_e := jcaughtN87169
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((this.f_FAILED_SQL_STATEMENT + l_stringBuffer), this, this.f_METHOD_GET_ROWS_WHERE_BETWEEN, l_e)
            }
            return JNull
            } else {
                throw jcaughtN87169
            }
        }
    }
}


