; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionEntity extends AbSqlBean {
    static jinterfaces := " TransactionEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_TransactionEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "vtrans"
    }
    jinit_TransactionEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_TransactionEntity()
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
        } catch Any as jcaughtN75009e {
            jcaughtN75009 := JR.caught(jcaughtN75009e)
            if (JR.instanceOf(jcaughtN75009, "Exception")) {
                l_e := jcaughtN75009
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "remove", l_e)
            }
            } else {
                throw jcaughtN75009
            }
        }
    }
    add_3(l_userName, l_orderNumber, l_paymentTransactionInterface) {
        try {
            l_values := BasicArrayListD().jinit_BasicArrayListD_0()
            l_values.add_1(l_orderNumber)
            l_values.add_1(l_userName)
            l_values.addAllList_1(l_paymentTransactionInterface.toVector_0())
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_values.add_1(l_time)
            l_values.add_1(l_time)
            super.insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "add")
            }
        } catch Any as jcaughtN75533e {
            jcaughtN75533 := JR.caught(jcaughtN75533e)
            if (JR.instanceOf(jcaughtN75533, "Exception")) {
                l_e := jcaughtN75533
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "add", l_e)
            }
            } else {
                throw jcaughtN75533
            }
        }
    }
    createTableStatement_0() {
        l_paymentTransactionKeysFactory := PaymentTransactionKeysFactory.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(OrderData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.f_USERNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_TRXTYPE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_TENDER.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_ACCT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EXPDATE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_AMT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_AUTHCODE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_MICR.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_CHECKNUM.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_NAME.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_STREET.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_CITY.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_STATE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_ZIP.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_DL.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_EMAIL.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_COMMENT1.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_COMMENT2.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_ORIGID.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_PONUM.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_DESC.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_DESC1TO4.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_INVNUM.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SHIPTOZIP.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SWIPE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_TAXAMT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_COMMCARD.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_DUTYAMT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_FREIGHTAMT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_ORDERDATE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_TAXEXEMPT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_COUNTRYCODE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_CUSTCODE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_CVV2.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_ABA.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_ACCTTYPE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_DISCOUNT.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_FIRSTNAME.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_LASTNAME.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SHIPFROMZIP.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_PRENOTE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_CHKTYPE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_DOB.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_PHONENUM.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SS.toString_0()).append_1(" VARCHAR(30) NOT NULL,").append_1(l_paymentTransactionKeysFactory.f_COMPANYNAME.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_COUNTRY.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SHIPTOCITY.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SHIPTOFIRSTNAME.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SHIPTOLASTNAME.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SHIPTOSTATE.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SHIPTOSTREET.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SPECIAL1.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SPECIAL2.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_paymentTransactionKeysFactory.f_SPECIAL3.toString_0()).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(EntryData.getInstance_0().f_LASTMODIFIED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(OrderData.f_ID).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


