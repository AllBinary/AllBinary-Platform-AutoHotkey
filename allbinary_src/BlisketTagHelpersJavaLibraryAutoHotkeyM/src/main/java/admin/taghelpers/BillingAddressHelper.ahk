; Generated Code Do Not Modify
; package admin.taghelpers

class BillingAddressHelper extends Table {
    f_logUtil := JNull
    f_stringUtil := JNull
    f_weblisketSession := JNull
    f_request := JNull
    f_userName := JNull
    f_streetAddress := JNull
    f_portion := JNull

    initFields_BillingAddressHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
    }
    jinit_BillingAddressHelper_2(l_hashMap, l_pageContext) {
        this.jinit_Table_0()
        this.initFields_BillingAddressHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        this.getAddressForm_0()
        return this
    }
    getAddressForm_0() {
        this.f_userName := this.f_request.getParameter_1(UserData.f_USERNAME)
        if ((this.f_userName == JNull)) {
            this.f_userName := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEUSERNAME)
        }
        this.f_streetAddress := StreetAddress().jinit_StreetAddress_1(this.f_request)
    }
    drop_0() {
        try {
            l_success := BillingAddressesEntity().jinit_BillingAddressesEntity_1(this.f_stringUtil.f_EMPTY_STRING).drop_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN90577e {
            jcaughtN90577 := JR.caught(jcaughtN90577e)
            if (JR.instanceOf(jcaughtN90577, "Exception")) {
                l_e := jcaughtN90577
            l_error := "Failed to drop Admin table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN90577
            }
        }
    }
    create_0() {
        try {
            l_success := BillingAddressesEntity().jinit_BillingAddressesEntity_1(this.f_stringUtil.f_EMPTY_STRING).createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN91029e {
            jcaughtN91029 := JR.caught(jcaughtN91029e)
            if (JR.instanceOf(jcaughtN91029, "Exception")) {
                l_e := jcaughtN91029
            l_error := "Failed to create user table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN91029
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_billingAddressesEntity := BillingAddressesEntity().jinit_BillingAddressesEntity_1(StringUtil.getInstance_0().f_EMPTY_STRING)
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(l_billingAddressesEntity, this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN91451e {
            jcaughtN91451 := JR.caught(jcaughtN91451e)
            if (JR.instanceOf(jcaughtN91451, "Exception")) {
                l_e := jcaughtN91451
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN91451
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(BillingAddressesEntity().jinit_BillingAddressesEntity_1(StringUtil.getInstance_0().f_EMPTY_STRING))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN91995e {
            jcaughtN91995 := JR.caught(jcaughtN91995e)
            if (JR.instanceOf(jcaughtN91995, "Exception")) {
                l_e := jcaughtN91995
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN91995
            }
        }
    }
    insert_0() {
        try {
            l_success := "Successfully Added Billing Address"
            BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).add_1(this.f_streetAddress)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "add()")
            }
            return l_success
        } catch Any as jcaughtN92486e {
            jcaughtN92486 := JR.caught(jcaughtN92486e)
            if (JR.instanceOf(jcaughtN92486, "Exception")) {
                l_e := jcaughtN92486
            l_error := "Failed to add Billing Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "add()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN92486
            }
        }
    }
    update_0() {
        try {
            l_success := "Successfully Updated Billing Address"
            BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).update_1(this.f_streetAddress)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Successfull update of a user Billing Address table", this, "update()")
            }
            return l_success
        } catch Any as jcaughtN92942e {
            jcaughtN92942 := JR.caught(jcaughtN92942e)
            if (JR.instanceOf(jcaughtN92942, "Exception")) {
                l_e := jcaughtN92942
            l_error := "Failed update of a User Billing Address Table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN92942
            }
        }
    }
    setToShippingAddress_0() {
        try {
            l_shippingAddressesEntityFactory := ShippingAddressesEntityFactory.getInstance_0()
            l_streetAddress := l_shippingAddressesEntityFactory.getInstance_1(this.f_weblisketSession.getUserName_0()).getDefault_0()
            if ((l_streetAddress != JNull)) {
                l_shippingAddressesEntityFactory.getInstance_1(this.f_weblisketSession.getUserName_0()).add_1(l_streetAddress)
            } else {
                return "No Shipping Address"
            }
            return StringUtil.getInstance_0().f_EMPTY_STRING
        } catch Any as jcaughtN93394e {
            jcaughtN93394 := JR.caught(jcaughtN93394e)
            if (JR.instanceOf(jcaughtN93394, "Exception")) {
                l_e := jcaughtN93394
            l_error := "Failed to Set Billing address to Shipping Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setToShippingAddress()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN93394
            }
        }
    }
    delete_0() {
        try {
            l_success := "Successfully Removed Billing Address"
            BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).remove_1(this.f_streetAddress.getId_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN93879e {
            jcaughtN93879 := JR.caught(jcaughtN93879e)
            if (JR.instanceOf(jcaughtN93879, "Exception")) {
                l_e := jcaughtN93879
            l_error := "Failed to remove Billing Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN93879
            }
        }
    }
    set_0() {
        try {
            l_success := "Successfully Set Billing Address"
            BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).setDefault_1(this.f_streetAddress.getId_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "set()")
            }
            return l_success
        } catch Any as jcaughtN94358e {
            jcaughtN94358 := JR.caught(jcaughtN94358e)
            if (JR.instanceOf(jcaughtN94358, "Exception")) {
                l_e := jcaughtN94358
            l_error := "Failed to set billing Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "set()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN94358
            }
        }
    }
}


