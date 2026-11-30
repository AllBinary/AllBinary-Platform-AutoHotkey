; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.address

class StreetAddressesEntity extends AbSqlBean {
    static jinterfaces := " StreetAddressesEntityInterface "
    f_logUtil := JNull
    f_userName := JNull

    initFields_StreetAddressesEntity() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StreetAddressesEntity_0() {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_StreetAddressesEntity()
        return this
    }
    jinit_StreetAddressesEntity_1(l_userName) {
        this.jinit_AbSqlBean_1(UserDbInitInfo().jinit_UserDbInitInfo_0())
        this.initFields_StreetAddressesEntity()
        this.f_userName := l_userName
        return this
    }
    remove_1(l_index) {
        try {
            l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_whereHashMap.put_2(UserData.f_USERNAME, this.f_userName)
            l_whereHashMap.put_2(StreetAddressData.f_ID, l_index.toString_0())
            super.deleteWhere_1(l_whereHashMap)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "remove")
            }
        } catch Any as jcaughtN74329e {
            jcaughtN74329 := JR.caught(jcaughtN74329e)
            if (JR.instanceOf(jcaughtN74329, "Exception")) {
                l_e := jcaughtN74329
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "remove", l_e)
            }
            } else {
                throw jcaughtN74329
            }
        }
    }
    add_1(l_address) {
        this.add_2(l_address, TableDataFactory.getInstance_0().f_INTEGER_MAX_VALUE_STRING)
    }
    add_2(l_address, l_index) {
        try {
            l_values := BasicArrayListD().jinit_BasicArrayListD_0()
            l_values.add_1(l_index)
            l_values.add_1(this.f_userName)
            l_values.add_1(StringUtil.getInstance_0().f_EMPTY_STRING)
            l_values.add_1(l_address.getName_0())
            l_values.add_1(l_address.getStreet_0())
            l_values.add_1(l_address.getCity_0())
            l_values.add_1(l_address.getState_0())
            l_values.add_1(l_address.getCode_0())
            l_values.add_1(l_address.getCountry_0())
            l_calendar := Calendar.getInstance_0()
            l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
            l_values.add_1(l_time)
            super.insert_1(l_values)
            this.setDefault_1(this.getLastId_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "add")
            }
        } catch Any as jcaughtN74943e {
            jcaughtN74943 := JR.caught(jcaughtN74943e)
            if (JR.instanceOf(jcaughtN74943, "Exception")) {
                l_e := jcaughtN74943
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "add", l_e)
            }
            } else {
                throw jcaughtN74943
            }
        }
    }
    update_1(l_address) {
        try {
            l_addressHashMap := l_address.toHashMap_0()
            l_whereKeyValuePairs := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyValuePairs.put_2(StreetAddressData.f_ID, l_address.getId_0())
            l_whereKeyValuePairs.put_2(UserData.f_USERNAME, this.f_userName)
            super.updateWhere_2(l_whereKeyValuePairs, l_addressHashMap)
            this.setDefault_1(l_address.getId_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "update")
            }
        } catch Any as jcaughtN75876e {
            jcaughtN75876 := JR.caught(jcaughtN75876e)
            if (JR.instanceOf(jcaughtN75876, "Exception")) {
                l_e := jcaughtN75876
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "add", l_e)
            }
            } else {
                throw jcaughtN75876
            }
        }
    }
    getLastId_0() {
        return super.getLargestIntegerInColumnWhere_3(StreetAddressData.f_ID, UserData.f_USERNAME, this.f_userName)
    }
    get_0() {
        try {
            l_streetAddressVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_keyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_keyAndValue.put_2(UserData.f_USERNAME, this.f_userName)
            l_addressList := super.getRows_1(l_keyAndValue)
            l_size := l_addressList.size_0()
            l_index := 0
            jforN76803 := true
            while ((jforN76803 ? (jforN76803 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_addressHashMap := l_addressList.get_1(l_index)
                l_streetAddress := StreetAddress().jinit_StreetAddress_1(l_addressHashMap)
                if ((l_streetAddress != JNull)) {
                    l_streetAddressVector.add_1(l_streetAddress)
                }
            }
            return l_streetAddressVector
        } catch Any as jcaughtN76560e {
            jcaughtN76560 := JR.caught(jcaughtN76560e)
            if (JR.instanceOf(jcaughtN76560, "Exception")) {
                l_e := jcaughtN76560
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN76560
            }
        }
    }
    get_1(l_index) {
        try {
            l_keyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_keyAndValue.put_2(UserData.f_USERNAME, this.f_userName)
            l_keyAndValue.put_2(StreetAddressData.f_ID, l_index.toString_0())
            l_addressHashMap := super.getRow_1(l_keyAndValue)
            if ((l_addressHashMap != JNull)) {
                return StreetAddress().jinit_StreetAddress_1(l_addressHashMap)
            } else {
                return JNull
            }
        } catch Any as jcaughtN77276e {
            jcaughtN77276 := JR.caught(jcaughtN77276e)
            if (JR.instanceOf(jcaughtN77276, "Exception")) {
                l_e := jcaughtN77276
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, this.f_commonStrings.f_GET, l_e)
            }
            return JNull
            } else {
                throw jcaughtN77276
            }
        }
    }
    getDefault_0() {
        try {
            l_addressHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_updateKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_updateKeyAndValue.put_2(StreetAddressData.f_DEFAULT, StreetAddressData.f_DEFAULT)
            l_updateKeyAndValue.put_2(UserData.f_USERNAME, this.f_userName)
            l_addressHashMap := super.getRow_1(l_updateKeyAndValue)
            if ((l_addressHashMap != JNull)) {
                l_streetAddress := StreetAddress().jinit_StreetAddress_1(l_addressHashMap)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "getDefault")
                }
                return l_streetAddress
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                    this.f_logUtil.putF_3("No Default Address Found", this, "getDefault")
                }
                return JNull
            }
        } catch Any as jcaughtN77790e {
            jcaughtN77790 := JR.caught(jcaughtN77790e)
            if (JR.instanceOf(jcaughtN77790, "Exception")) {
                l_e := jcaughtN77790
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "getDefault", l_e)
            }
            return JNull
            } else {
                throw jcaughtN77790
            }
        }
    }
    setDefault_1(l_value) {
        try {
            l_updateKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyAndValue := StdUtil.getInstance_0().createHashMap_0()
            l_whereKeyAndValue.put_2(UserData.f_USERNAME, this.f_userName)
            l_streetAddress := this.getDefault_0()
            if ((l_streetAddress != JNull)) {
                l_updateKeyAndValue.put_2(StreetAddressData.f_DEFAULT, StringUtil.getInstance_0().f_EMPTY_STRING)
                l_whereKeyAndValue.put_2(StreetAddressData.f_ID, l_streetAddress.getId_0())
                super.updateWhere_2(l_whereKeyAndValue, l_updateKeyAndValue)
            }
            l_whereKeyAndValue.put_2(StreetAddressData.f_ID, l_value)
            l_updateKeyAndValue.put_2(StreetAddressData.f_DEFAULT, StreetAddressData.f_DEFAULT)
            super.updateWhere_2(l_whereKeyAndValue, l_updateKeyAndValue)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_SUCCESS, this, "setDefault")
            }
        } catch Any as jcaughtN78554e {
            jcaughtN78554 := JR.caught(jcaughtN78554e)
            if (JR.instanceOf(jcaughtN78554, "Exception")) {
                l_e := jcaughtN78554
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "setShippingAddress", l_e)
            }
            } else {
                throw jcaughtN78554
            }
        }
    }
    getUserName_0() {
        return this.f_userName
    }
    createTableStatement_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_sqlStrings.f_CREATE_TABLE).append_1(this.getTableName_0()).append_1(this.f_sqlStrings.f_START).append_1(StreetAddressData.f_ID).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(UserData.f_USERNAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(StreetAddressData.f_DEFAULT).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(StreetAddressData.f_NAME).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN_NOT_NULL).append_1(StreetAddressData.f_STREET).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(StreetAddressData.f_CITY).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(StreetAddressData.f_STATE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(StreetAddressData.f_CODE).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(StreetAddressData.f_COUNTRY).append_1(this.f_sqlTypeStrings.f_MAX_CHAR_COLUMN).append_1(EntryData.getInstance_0().f_TIMECREATED).append_1(this.f_sqlTypeStrings.f_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.f_sqlStrings.f_PRIMARY_KEY).append_1(StreetAddressData.f_ID).append_1(this.f_sqlStrings.f_END)
        return l_stringBuffer.toString_0()
    }
    createTable_0() {
        return super.createTable_1(this.createTableStatement_0())
    }
    drop_0() {
        return super.dropTable_0()
    }
    dropTable_0() {
        return super.dropTable_0()
    }
}


