; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbSqlColumn extends AbSqlTable {
    f_logUtil := JNull
    f_LARGEST_INT_VALUE_IN_COLUMN := JNull
    f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN := JNull
    f_METHOD_GET_COLUMN := JNull
    f_METHOD_GET_COLUMN_WHERE := JNull
    f_INVALID_RESULT := JNull

    initFields_AbSqlColumn() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_LARGEST_INT_VALUE_IN_COLUMN := "`nLargest Int Value in column: "
        this.f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN := "getLargestIntegerInColumn"
        this.f_METHOD_GET_COLUMN := "getColumn"
        this.f_METHOD_GET_COLUMN_WHERE := "getColumnWhere"
        this.f_INVALID_RESULT := "-1"
    }
    jinit_AbSqlColumn_1(l_databaseConnectionInfoInterface) {
        this.jinit_AbSqlTable_1(l_databaseConnectionInfoInterface)
        this.initFields_AbSqlColumn()
        return this
    }
    getLargestIntegerInColumnWhere_3(l_columnName, l_key, l_value) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT)
        l_stringBuffer.append_1(l_columnName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        l_stringBuffer.append_1(l_key)
        l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
        l_stringBuffer.append_1(l_value)
        l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
        l_sqlStatement := l_stringBuffer.toString_0()
        try {
            l_largest := 0
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            while (l_rset.next_0()) {
                l_intValue := l_rset.getInt_1(l_columnName)
                if ((l_intValue > l_largest)) {
                    l_largest := l_intValue
                }
            }
            l_largestAsString := l_largest.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(this.f_sqlStrings.f_SQL_STATEMENT_LABEL)
                l_stringBuffer.append_1(l_sqlStatement)
                l_stringBuffer.append_1(this.f_LARGEST_INT_VALUE_IN_COLUMN)
                l_stringBuffer.append_1(l_largestAsString)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN)
            }
            return l_largestAsString
        } catch Any as jcaughtN71786e {
            jcaughtN71786 := JR.caught(jcaughtN71786e)
            if (JR.instanceOf(jcaughtN71786, "Exception")) {
                l_e := jcaughtN71786
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_GET_LARGETS_INTEGER_IN_COLUMN, l_e)
            }
            return this.f_INVALID_RESULT
            } else {
                throw jcaughtN71786
            }
        }
    }
    getColumn_1(l_columnName) {
        l_column := BasicArrayListD().jinit_BasicArrayListD_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT)
        l_stringBuffer.append_1(l_columnName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_sqlStatement := l_stringBuffer.toString_0()
        try {
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            while (l_rset.next_0()) {
                l_field := l_rset.getObject_1(l_columnName).toString_0()
                l_column.add_1(l_field)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(this.f_sqlStrings.f_SQL_STATEMENT_LABEL)
                l_stringBuffer.append_1(l_sqlStatement)
                l_stringBuffer.append_1(this.f_sqlStrings.f_COLUMN_VALUE)
                l_stringBuffer.append_1(l_column.toString_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET_COLUMN)
            }
            return l_column
        } catch Any as jcaughtN72954e {
            jcaughtN72954 := JR.caught(jcaughtN72954e)
            if (JR.instanceOf(jcaughtN72954, "Exception")) {
                l_e := jcaughtN72954
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_GET_COLUMN, l_e)
            }
            return l_column
            } else {
                throw jcaughtN72954
            }
        }
    }
    getColumnWhere_3(l_columnName, l_key, l_value) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT)
        l_stringBuffer.append_1(l_columnName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        l_stringBuffer.append_1(l_key)
        l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
        l_stringBuffer.append_1(l_value)
        l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
        l_sqlStatement := l_stringBuffer.toString_0()
        l_column := BasicArrayListD().jinit_BasicArrayListD_0()
        l_rset := JNull
        l_field := JNull
        try {
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            while (l_rset.next_0()) {
                l_field := l_rset.getObject_1(l_columnName).toString_0()
                l_column.add_1(l_field)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(this.f_sqlStrings.f_SQL_STATEMENT_LABEL)
                l_stringBuffer.append_1(l_sqlStatement)
                l_stringBuffer.append_1(this.f_sqlStrings.f_COLUMN_VALUE)
                l_stringBuffer.append_1(l_column.toString_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET_COLUMN_WHERE)
            }
            return l_column
        } catch Any as jcaughtN74223e {
            jcaughtN74223 := JR.caught(jcaughtN74223e)
            if (JR.instanceOf(jcaughtN74223, "Exception")) {
                l_e := jcaughtN74223
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_GET_COLUMN_WHERE, l_e)
            }
            return l_column
            } else {
                throw jcaughtN74223
            }
        }
    }
}


