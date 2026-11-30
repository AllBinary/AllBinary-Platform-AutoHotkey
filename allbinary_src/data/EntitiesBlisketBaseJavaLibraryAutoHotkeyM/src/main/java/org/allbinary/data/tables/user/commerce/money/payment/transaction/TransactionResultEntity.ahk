; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionResultEntity extends AbSqlBean {
    static jinterfaces := " TransactionResultEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_TransactionResultEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "vresults"
    }
    jinit_TransactionResultEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_TransactionResultEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    remove_2(l_userName, l_orderNumber) {
        try {
            l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_whereHashMap.put_2(OrderData.f_ID, l_orderNumber)
            l_whereHashMap.put_2(UserData.f_USERNAME, l_userName)
            super.deleteWhere_1(l_whereHashMap)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "remove")
            }
        } catch Any as jcaughtN74426e {
            jcaughtN74426 := JR.caught(jcaughtN74426e)
            if (JR.instanceOf(jcaughtN74426, "Exception")) {
                l_e := jcaughtN74426
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "remove", l_e)
            }
            } else {
                throw jcaughtN74426
            }
        }
    }
    add_3(l_userName, l_orderNumber, l_transactionResultInterface) {
        try {
            l_values := BasicArrayListD().jinit_BasicArrayListD_0()
            l_values.add_1(l_orderNumber)
            l_values.add_1(l_userName)
            l_values.addAllList_1(l_transactionResultInterface.getValues_0())
            l_calendar := Calendar.getInstance_0()
            l_time := l_calendar.getTimeInMillis_0().toString_0()
            l_values.add_1(l_time)
            l_values.add_1(l_time)
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "add")
            }
        } catch Any as jcaughtN74950e {
            jcaughtN74950 := JR.caught(jcaughtN74950e)
            if (JR.instanceOf(jcaughtN74950, "Exception")) {
                l_e := jcaughtN74950
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "add", l_e)
            }
            } else {
                throw jcaughtN74950
            }
        }
    }
    getTransactionResultInterface_1(l_orderNumber) {
        try {
            l_resultHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_updateKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_updateKeyAndValue.put_2(OrderData.f_ID, l_orderNumber)
            l_resultHashMap := super.getRow_1(l_updateKeyAndValue)
            if ((l_resultHashMap != JNull)) {
                l_transactionResult := TransactionResult().jinit_TransactionResult_1(l_resultHashMap)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "getTransactionResultInterface")
                }
                return l_transactionResult
            } else {
                return JNull
            }
        } catch Any as jcaughtN75645e {
            jcaughtN75645 := JR.caught(jcaughtN75645e)
            if (JR.instanceOf(jcaughtN75645, "Exception")) {
                l_e := jcaughtN75645
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "getTransactionResultInterface", l_e)
            }
            return JNull
            } else {
                throw jcaughtN75645
            }
        }
    }
    createTableStatement_0() {
        l_paymentTransactionKeysFactory := PaymentTransactionKeysFactory.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(OrderData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.f_USERNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_RESULT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_PNREF.toString_0()).append_1(this.f_sqlTypeStrings.f_TWELVE_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_RESPMSG.toString_0()).append_1(this.f_sqlTypeStrings.f_BLOB_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_AUTHCODE.toString_0()).append_1(this.f_sqlTypeStrings.f_SIX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_AVSADDR.toString_0()).append_1(this.f_sqlTypeStrings.f_ONE_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_AVSZIP.toString_0()).append_1(this.f_sqlTypeStrings.f_ONE_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_ORIGRESULT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_STATUS.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_FRAUDCODE.toString_0()).append_1(this.f_sqlTypeStrings.f_TWO_INT_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_FRAUDMSG.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_INT_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_ERRCODE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_INT_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_SCORE.toString_0()).append_1(this.f_sqlTypeStrings.f_THREE_INT_NOT_NULL)
        l_stringBuffer.append_1(l_paymentTransactionKeysFactory.f_REASON1.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_REASON2.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_REASON3.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXCEPTION1.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXCEPTION2.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXCEPTION3.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXCEPTION4.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXCEPTION5.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXCEPTION6.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXCEPTION7.toString_0()).append_1(this.f_sqlTypeStrings.f_FOUR_INT_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(OrderData.f_ID).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


