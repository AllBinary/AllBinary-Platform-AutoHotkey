; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql

class AbSqlBean extends AbSqlRow {
    f_logUtil := JNull
    f_METHOD_GET_FIELD := JNull
    f_METHOD_IS_SUBSET_OF_ENTRY := JNull

    initFields_AbSqlBean() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_METHOD_GET_FIELD := "getField"
        this.f_METHOD_IS_SUBSET_OF_ENTRY := "isSubsetOfEntry"
    }
    jinit_AbSqlBean_1(l_databaseConnectionInfoInterface) {
        this.jinit_AbSqlRow_1(l_databaseConnectionInfoInterface)
        this.initFields_AbSqlBean()
        return this
    }
    getField_3(l_key, l_value, l_requestedField) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT)
        l_stringBuffer.append_1(l_requestedField)
        l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        l_stringBuffer.append_1(l_key)
        l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
        l_stringBuffer.append_1(l_value)
        l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
        l_sqlStatement := l_stringBuffer.toString_0()
        try {
            l_field := this.f_stringUtil.f_EMPTY_STRING
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            while (l_rset.next_0()) {
                l_field := l_rset.getString_1(l_requestedField)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1(this.f_sqlStrings.f_SQL_STATEMENT_LABEL)
                    l_stringBuffer.append_1(l_sqlStatement)
                    l_stringBuffer.append_1(this.f_sqlStrings.f_FIELD_VALUE)
                    l_stringBuffer.append_1(l_field)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET_FIELD)
                }
                return l_field
            }
            return JNull
        } catch Any as jcaughtN72028e {
            jcaughtN72028 := JR.caught(jcaughtN72028e)
            if (JR.instanceOf(jcaughtN72028, "Exception")) {
                l_e := jcaughtN72028
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_GET_FIELD, l_e)
            }
            return (JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement)
            } else {
                throw jcaughtN72028
            }
        }
    }
    getField_2(l_keysAndValues, l_requestedField) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT)
        l_stringBuffer.append_1(l_requestedField)
        l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
        l_stringBuffer.append_1(this.getTableName_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
        try {
            l_field := this.f_stringUtil.f_EMPTY_STRING
            l_set := l_keysAndValues.keySet_0()
            l_keyArray := l_set.toArray_0()
            l_size := l_keyArray.Length
            l_key := JNull
            l_value := JNull
            l_i := 0
            jforN73327 := true
            while ((jforN73327 ? (jforN73327 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_key := l_keyArray[l_i + 1]
                l_value := JString.newString_1(l_keysAndValues.get_1(l_key))
                l_stringBuffer.append_1(l_key)
                l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
                l_stringBuffer.append_1(l_value)
                l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
                if ((l_i < JR.i32(l_size - 1))) {
                    l_stringBuffer.append_1(this.f_sqlStrings.f_AND)
                }
            }
            l_sqlStatement := l_stringBuffer.toString_0()
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            while (l_rset.next_0()) {
                l_field := l_rset.getString_1(l_requestedField)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1(this.f_sqlStrings.f_SQL_STATEMENT_LABEL)
                    l_stringBuffer.append_1(l_sqlStatement)
                    l_stringBuffer.append_1(this.f_sqlStrings.f_FIELD_VALUE)
                    l_stringBuffer.append_1(l_field)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD_GET_FIELD)
                }
                return l_field
            }
            return JNull
        } catch Any as jcaughtN73068e {
            jcaughtN73068 := JR.caught(jcaughtN73068e)
            if (JR.instanceOf(jcaughtN73068, "Exception")) {
                l_e := jcaughtN73068
            l_sqlStatement := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_GET_FIELD, l_e)
            }
            return (JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement)
            } else {
                throw jcaughtN73068
            }
        }
    }
    isSubsetOfEntry_3(l_key, l_value, l_columnsAndValues) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_SELECT)
        try {
            l_keyArray := l_columnsAndValues.keySet_0().toArray_0()
            l_size := l_keyArray.Length
            l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
            l_stringBuffer.append_1(l_key)
            l_i := 0
            jforN74853 := true
            while ((jforN74853 ? (jforN74853 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
                l_stringBuffer.append_1(l_keyArray[l_i + 1].toString_0())
            }
            l_stringBuffer.append_1(this.f_sqlStrings.f_FROM)
            l_stringBuffer.append_1(this.getTableName_0())
            l_stringBuffer.append_1(this.f_sqlStrings.f_WHERE)
            l_stringBuffer.append_1(l_key)
            l_stringBuffer.append_1(this.f_sqlStrings.f_EQUAL_QUOTE)
            l_stringBuffer.append_1(l_value)
            l_stringBuffer.append_1(this.f_sqlStrings.f_CLOSE_QUOTE)
            l_sqlStatement := l_stringBuffer.toString_0()
            l_rset := this.executeSQLStatement_1(l_sqlStatement)
            l_columnName := JNull
            l_field := JNull
            while (l_rset.next_0()) {
                l_keyArray2 := l_columnsAndValues.keySet_0().toArray_0()
                l_size2 := l_keyArray2.Length
                l_i := 0
                jforN75544 := true
                while ((jforN75544 ? (jforN75544 := false, true) : (l_i++, true)) && ((l_i < l_size2))) {
                    l_columnName := l_keyArray2[l_i + 1].toString_0()
                    l_field := l_rset.getObject_1(l_columnName).toString_0()
                    if ((l_field.compareTo_1(l_columnsAndValues.get_1(l_columnName)) != 0)) {
                        return GLOBALS2.f_NOTASUBSET
                    }
                }
            }
            if ((!JR.eq(l_rset.getRow_0(), 1))) {
                return GLOBALS2.f_NOTASUBSET
            } else {
                return GLOBALS2.f_ISASUBSET
            }
        } catch Any as jcaughtN74663e {
            jcaughtN74663 := JR.caught(jcaughtN74663e)
            if (JR.instanceOf(jcaughtN74663, "Exception")) {
                l_e := jcaughtN74663
            l_sqlStatement := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                this.f_logUtil.put_4((JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement), this, this.f_METHOD_IS_SUBSET_OF_ENTRY, l_e)
            }
            return (JR.str(this.f_FAILED_SQL_STATEMENT) . l_sqlStatement)
            } else {
                throw jcaughtN74663
            }
        }
    }
}


