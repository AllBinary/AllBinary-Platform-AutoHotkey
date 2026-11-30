; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.gateway

class PaymentGatewayEntity extends AbSqlBean {
    static jinterfaces := " PaymentGatewayEntityInterface "
    f_logUtil := JNull
    f_tableName := JNull

    initFields_PaymentGatewayEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tableName := "paymentgateways"
    }
    jinit_PaymentGatewayEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_PaymentGatewayEntity()
        this.setTableName_1(this.f_tableName)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    add_1(l_paymentGatewayInterface) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "add")
            }
            l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_vector.add_1(PaymentGatewayIdGenerator().jinit_PaymentGatewayIdGenerator_0().getNext_0())
            l_vector.addAllList_1(PaymentGatewayEncryptedMapping().jinit_PaymentGatewayEncryptedMapping_1(l_paymentGatewayInterface).toVector_0())
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_vector.add_1(l_time)
            l_vector.add_1(l_time)
            super.insert_1(l_vector)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, "add")
            }
        } catch Any as jcaughtN76185e {
            jcaughtN76185 := JR.caught(jcaughtN76185e)
            if (JR.instanceOf(jcaughtN76185, "Exception")) {
                l_e := jcaughtN76185
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "add", l_e)
            }
            } else {
                throw jcaughtN76185
            }
        }
    }
    update_1(l_paymentGatewayInterface) {
        try {
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_paymentGatewayInterface.setLastModified_1(l_time)
            l_whereKeyValuePairs := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyValuePairs.put_2(StoreFrontData.getInstance_0().f_NAME.toString_0(), l_paymentGatewayInterface.getStoreName_0())
            l_whereKeyValuePairs.put_2(PaymentGatewayData.f_NAME.toString_0(), l_paymentGatewayInterface.getName_0())
            if ((l_whereKeyValuePairs.get_1(EntryData.getInstance_0().f_TIMECREATED) != JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("Don't update TimeCreated for update"))
            }
            l_updateHashMap := PaymentGatewayEncryptedMapping().jinit_PaymentGatewayEncryptedMapping_1(l_paymentGatewayInterface).toHashMap_0()
            super.updateWhere_2(l_whereKeyValuePairs, l_updateHashMap)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "update")
            }
        } catch Any as jcaughtN76975e {
            jcaughtN76975 := JR.caught(jcaughtN76975e)
            if (JR.instanceOf(jcaughtN76975, "Exception")) {
                l_e := jcaughtN76975
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "update", l_e)
            }
            } else {
                throw jcaughtN76975
            }
        }
    }
    getPaymentGatewayInterface_2(l_storeName, l_paymentType) {
        try {
            l_paymentGatewayHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyAndValue.put_2(StoreFrontData.getInstance_0().f_NAME.toString_0(), l_storeName)
            l_whereKeyAndValue.put_2(PaymentGatewayData.f_NAME.toString_0(), l_paymentType.getName_0())
            l_paymentGatewayHashMap := super.getRow_1(l_whereKeyAndValue)
            if ((l_paymentGatewayHashMap != JNull)) {
                l_userName := l_paymentGatewayHashMap.get_1(UserData.f_USERNAME.toString_0())
                l_password := l_paymentGatewayHashMap.get_1(UserData.f_PASSWORD.toString_0())
                l_special1 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL1.toString_0())
                l_special2 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL2.toString_0())
                l_special3 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL3.toString_0())
                l_special4 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL4.toString_0())
                l_special5 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL5.toString_0())
                l_special6 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL6.toString_0())
                l_special7 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL7.toString_0())
                l_special8 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL8.toString_0())
                l_special9 := l_paymentGatewayHashMap.get_1(PaymentGatewayData.f_SPECIAL9.toString_0())
                l_superCrypt := SuperCrypt().jinit_SuperCrypt_1(PaymentGatewayData.f_CRYPTNUM)
                l_paymentGatewayHashMap.put_2(UserData.f_USERNAME.toString_0(), l_superCrypt.decrypt_1(l_userName))
                l_paymentGatewayHashMap.put_2(UserData.f_PASSWORD.toString_0(), l_superCrypt.decrypt_1(l_password))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL1.toString_0(), l_superCrypt.decrypt_1(l_special1))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL2.toString_0(), l_superCrypt.decrypt_1(l_special2))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL3.toString_0(), l_superCrypt.decrypt_1(l_special3))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL4.toString_0(), l_superCrypt.decrypt_1(l_special4))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL5.toString_0(), l_superCrypt.decrypt_1(l_special5))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL6.toString_0(), l_superCrypt.decrypt_1(l_special6))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL7.toString_0(), l_superCrypt.decrypt_1(l_special7))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL8.toString_0(), l_superCrypt.decrypt_1(l_special8))
                l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL9.toString_0(), l_superCrypt.decrypt_1(l_special9))
                l_paymentGatewayInterface := PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(l_paymentGatewayHashMap)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "getPaymentGatewayInterface()")
                }
                return l_paymentGatewayInterface
            } else {
                return PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(l_paymentType)
            }
        } catch Any as jcaughtN77816e {
            jcaughtN77816 := JR.caught(jcaughtN77816e)
            if (JR.instanceOf(jcaughtN77816, "Exception")) {
                l_e := jcaughtN77816
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(("Command Failed for paymentType: " . l_paymentType.getName_0()), this, "getPaymentGatewayInterface", l_e)
            }
            return JNull
            } else {
                throw jcaughtN77816
            }
        }
    }
    findPaymentTypeVectorByStore_1(l_storeName) {
        try {
            l_paymentGatewayNameVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_paymentGatewayNameVector := super.getColumnWhere_3(PaymentGatewayData.f_NAME.toString_0(), StoreFrontData.getInstance_0().f_NAME.toString_0(), l_storeName)
            if ((l_paymentGatewayNameVector != JNull)) {
                l_paymentGatewayVector := BasicArrayListD().jinit_BasicArrayListD_0()
                l_size := l_paymentGatewayNameVector.size_0()
                l_i := 0
                jforN80626 := true
                while ((jforN80626 ? (jforN80626 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                    l_paymentTypeString := l_paymentGatewayNameVector.get_1(l_i)
                    l_paymentType := BasicPaymentTypeUtil.getInstance_0().get_1(l_paymentTypeString)
                    l_paymentGatewayVector.add_1(l_paymentType)
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "findPaymentTypeVectorByStore()")
                }
                return l_paymentGatewayVector
            } else {
                return BasicArrayListD().jinit_BasicArrayListD_0()
            }
        } catch Any as jcaughtN80355e {
            jcaughtN80355 := JR.caught(jcaughtN80355e)
            if (JR.instanceOf(jcaughtN80355, "Exception")) {
                l_e := jcaughtN80355
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "findPaymentTypeVectorByStore", l_e)
            }
            return JNull
            } else {
                throw jcaughtN80355
            }
        }
    }
    remove_2(l_storeName, l_paymentType) {
        try {
            l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_whereHashMap.put_2(StoreFrontData.getInstance_0().f_NAME.toString_0(), l_storeName)
            l_whereHashMap.put_2(PaymentGatewayData.f_NAME.toString_0(), l_paymentType.getName_0())
            super.deleteWhere_1(l_whereHashMap)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "remove")
            }
        } catch Any as jcaughtN81202e {
            jcaughtN81202 := JR.caught(jcaughtN81202e)
            if (JR.instanceOf(jcaughtN81202, "Exception")) {
                l_e := jcaughtN81202
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "remove", l_e)
            }
            } else {
                throw jcaughtN81202
            }
        }
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE)
        l_stringBuffer.append_1(this.f_tableName)
        l_stringBuffer.append_1(this.f_sqlStrings.f_START)
        l_stringBuffer.append_1(PaymentGatewayData.f_ID.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_ENABLE)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(StoreFrontData.getInstance_0().f_NAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_NAME.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentData.f_METHOD)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_MODE.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_TESTPROTOCOL.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_TESTSERVER.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_TESTPORT.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_TESTPATH.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SERVERPROTOCOL.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SERVER.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SERVERPORT.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SERVERPATH.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(UserData.f_USERNAME)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(UserData.f_PASSWORD)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_TIMEOUT.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_PROXYPROTOCOL.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_PROXYSERVER.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_PROXYPORT.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_PROXYPATH.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_PROXYUSERNAME.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_PROXYPASSWORD.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_PROXYTIMEOUT.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL1.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL2.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL3.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL4.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL5.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL6.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL7.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL8.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(PaymentGatewayData.f_SPECIAL9.toString_0())
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_LASTMODIFIED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(EntryData.getInstance_0().f_TIMECREATED)
        l_stringBuffer.append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL)
        l_stringBuffer.append_1(this.f_sqlStrings.f_PRIMARY_KEY)
        l_stringBuffer.append_1(PaymentGatewayData.f_ID.toString_0())
        l_stringBuffer.append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


