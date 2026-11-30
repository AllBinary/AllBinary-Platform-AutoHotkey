; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment

class PaymentEntity extends AbSqlBean {
    static jinterfaces := " PaymentEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_PaymentEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "payment"
    }
    jinit_PaymentEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_PaymentEntity()
        this.setTableName_1(this.f_tableName)
        return this
    }
    getLastId_1(l_userName) {
        return super.getLargestIntegerInColumnWhere_3(PaymentData.f_ID, UserData.f_USERNAME, l_userName)
    }
    setDefault_2(l_userName, l_index) {
        try {
            l_updateKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyAndValue.put_2(UserData.f_USERNAME, l_userName)
            l_paymentInterface := this.getDefault_1(l_userName)
            if ((l_paymentInterface != JNull)) {
                l_updateKeyAndValue.put_2(EntryData.getInstance_0().f_DEFAULT, StringUtil.getInstance_0().f_EMPTY_STRING)
                l_whereKeyAndValue.put_2(PaymentData.f_ID, l_paymentInterface.getId_0())
                super.updateWhere_2(l_whereKeyAndValue, l_updateKeyAndValue)
            }
            l_updateKeyAndValue.put_2(EntryData.getInstance_0().f_DEFAULT, EntryData.getInstance_0().f_DEFAULT)
            l_whereKeyAndValue.put_2(PaymentData.f_ID, l_index.toString_0())
            super.updateWhere_2(l_whereKeyAndValue, l_updateKeyAndValue)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "setDefault")
            }
        } catch Any as jcaughtN75787e {
            jcaughtN75787 := JR.caught(jcaughtN75787e)
            if (JR.instanceOf(jcaughtN75787, "Exception")) {
                l_e := jcaughtN75787
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "setDefault", l_e)
            }
            } else {
                throw jcaughtN75787
            }
        }
    }
    get_1(l_userName) {
        try {
            l_paymentVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_keyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_keyAndValue.put_2(UserData.f_USERNAME, l_userName)
            l_paymentList := super.getRows_1(l_keyAndValue)
            l_size := l_paymentList.size_0()
            l_index := 0
            jforN76917 := true
            while ((jforN76917 ? (jforN76917 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_paymentHashMap := l_paymentList.get_1(l_index)
                l_payment := Payment().jinit_Payment_1(l_paymentHashMap)
                if ((l_payment != JNull)) {
                    l_paymentVector.add_1(l_payment)
                }
            }
            return l_paymentVector
        } catch Any as jcaughtN76677e {
            jcaughtN76677 := JR.caught(jcaughtN76677e)
            if (JR.instanceOf(jcaughtN76677, "Exception")) {
                l_e := jcaughtN76677
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN76677
            }
        }
    }
    getDefault_1(l_userName) {
        try {
            l_paymentHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_updateKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_updateKeyAndValue.put_2(EntryData.getInstance_0().f_DEFAULT, EntryData.getInstance_0().f_DEFAULT)
            l_updateKeyAndValue.put_2(UserData.f_USERNAME, l_userName)
            l_paymentHashMap := super.getRow_1(l_updateKeyAndValue)
            if ((l_paymentHashMap != JNull)) {
                l_payment := Payment().jinit_Payment_1(l_paymentHashMap)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "getDefault")
                }
                return l_payment
            } else {
                return JNull
            }
        } catch Any as jcaughtN77406e {
            jcaughtN77406 := JR.caught(jcaughtN77406e)
            if (JR.instanceOf(jcaughtN77406, "Exception")) {
                l_e := jcaughtN77406
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "getDefault", l_e)
            }
            return JNull
            } else {
                throw jcaughtN77406
            }
        }
    }
    remove_2(l_userName, l_index) {
        try {
            l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_whereHashMap.put_2(UserData.f_USERNAME, l_userName)
            l_whereHashMap.put_2(PaymentData.f_ID, l_index.toString_0())
            super.deleteWhere_1(l_whereHashMap)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "remove")
            }
        } catch Any as jcaughtN78116e {
            jcaughtN78116 := JR.caught(jcaughtN78116e)
            if (JR.instanceOf(jcaughtN78116, "Exception")) {
                l_e := jcaughtN78116
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "remove", l_e)
            }
            } else {
                throw jcaughtN78116
            }
        }
    }
    add_2(l_userName, l_paymentInterface) {
        try {
            l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_vector.add_1(PaymentIdGenerator().jinit_PaymentIdGenerator_0().getNext_0())
            l_vector.add_1(l_userName)
            l_vector.add_1(StringUtil.getInstance_0().f_EMPTY_STRING)
            l_vector.add_1(l_paymentInterface.getName_0())
            l_vector.add_1(l_paymentInterface.getType_0())
            l_vector.add_1(l_paymentInterface.getExpiration_0())
            l_random := JRandom().jinit_JRandom_0().nextInt_1(SuperCrypt.f_KEYMAX)
            l_vector.add_1(SuperCrypt().jinit_SuperCrypt_1(l_random).encrypt_1(l_paymentInterface.getNumber_0()))
            l_vector.add_1(l_random.toString_0())
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_vector.add_1(l_time)
            super.insert_1(l_vector)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "add")
            }
        } catch Any as jcaughtN78648e {
            jcaughtN78648 := JR.caught(jcaughtN78648e)
            if (JR.instanceOf(jcaughtN78648, "Exception")) {
                l_e := jcaughtN78648
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "add", l_e)
            }
            } else {
                throw jcaughtN78648
            }
        }
    }
    createTableStatement_0() {
        l_entryData := EntryData.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.f_tableName).append_1(this.f_sqlStrings.f_START).append_1(PaymentData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(UserData.f_USERNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_entryData.f_DEFAULT).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.f_TYPE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.f_EXPIRATION).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(PaymentData.f_NUMBER).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(l_entryData.f_ENCRYPTION).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(l_entryData.f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(PaymentData.f_ID).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    drop_0() {
        return super.dropTable_0()
    }
    insert_1(l_values) {
        super.insert_1(l_values)
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


