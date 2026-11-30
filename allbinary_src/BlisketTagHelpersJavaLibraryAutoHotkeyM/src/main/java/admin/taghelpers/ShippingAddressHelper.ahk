; Generated Code Do Not Modify
; package admin.taghelpers

class ShippingAddressHelper extends BasicTable {
    f_logUtil := JNull
    f_stringUtil := JNull
    f_weblisketSession := JNull
    f_request := JNull
    f_userName := JNull
    f_streetAddress := JNull
    f_portion := JNull

    initFields_ShippingAddressHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
    }
    jinit_ShippingAddressHelper_2(l_hashMap, l_pageContext) {
        this.jinit_BasicTable_0()
        this.initFields_ShippingAddressHelper()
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
            l_success := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.f_stringUtil.f_EMPTY_STRING).drop_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, this.f_commonStrings.f_DROP)
            }
            return l_success
        } catch Any as jcaughtN73905e {
            jcaughtN73905 := JR.caught(jcaughtN73905e)
            if (JR.instanceOf(jcaughtN73905, "Exception")) {
                l_e := jcaughtN73905
            l_error := "Failed to drop Admin table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_DROP, l_e)
            }
            return l_error
            } else {
                throw jcaughtN73905
            }
        }
    }
    create_0() {
        try {
            l_success := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.f_stringUtil.f_EMPTY_STRING).createTable_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "create()")
            }
            return l_success
        } catch Any as jcaughtN74357e {
            jcaughtN74357 := JR.caught(jcaughtN74357e)
            if (JR.instanceOf(jcaughtN74357, "Exception")) {
                l_e := jcaughtN74357
            l_error := "Failed to create user table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74357
            }
        }
    }
    restore_0() {
        try {
            l_success := "Restore Successful"
            l_result := AbSqlTableUtil.getInstance_0().restoreTable_2(ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(StringUtil.getInstance_0().f_EMPTY_STRING), this.f_portion)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "restore()")
            }
            return l_result
        } catch Any as jcaughtN74779e {
            jcaughtN74779 := JR.caught(jcaughtN74779e)
            if (JR.instanceOf(jcaughtN74779, "Exception")) {
                l_e := jcaughtN74779
            l_error := "Failed to restore backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "restore()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74779
            }
        }
    }
    backup_0() {
        try {
            l_success := "Backup Successful"
            l_result := AbSqlTableUtil.getInstance_0().backupTable_1(ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(StringUtil.getInstance_0().f_EMPTY_STRING))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "backup()")
            }
            return l_result
        } catch Any as jcaughtN75278e {
            jcaughtN75278 := JR.caught(jcaughtN75278e)
            if (JR.instanceOf(jcaughtN75278, "Exception")) {
                l_e := jcaughtN75278
            l_error := "Failed to make backup"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "backup()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75278
            }
        }
    }
    insert_0() {
        try {
            l_success := "Successfully Added Shipping Address"
            ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).add_1(this.f_streetAddress)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert")
            }
            return l_success
        } catch Any as jcaughtN75769e {
            jcaughtN75769 := JR.caught(jcaughtN75769e)
            if (JR.instanceOf(jcaughtN75769, "Exception")) {
                l_e := jcaughtN75769
            l_error := "Failed to add Shipping streetAddress"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75769
            }
        }
    }
    update_0() {
        try {
            l_success := "Successfully Updated Shipping Address"
            ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).update_1(this.f_streetAddress)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Successfull update of a Users Shipping Address table", this, "update()")
            }
            return l_success
        } catch Any as jcaughtN76225e {
            jcaughtN76225 := JR.caught(jcaughtN76225e)
            if (JR.instanceOf(jcaughtN76225, "Exception")) {
                l_e := jcaughtN76225
            l_error := "Failed update of a Users Shipping Address Table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update", l_e)
            }
            return l_error
            } else {
                throw jcaughtN76225
            }
        }
    }
    setToBillingAddress_0() {
        try {
            l_streetAddress := BillingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).getDefault_0()
            if ((l_streetAddress != JNull)) {
                ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).add_1(l_streetAddress)
            } else {
                return "No Billing Address"
            }
            return StringUtil.getInstance_0().f_EMPTY_STRING
        } catch Any as jcaughtN76677e {
            jcaughtN76677 := JR.caught(jcaughtN76677e)
            if (JR.instanceOf(jcaughtN76677, "Exception")) {
                l_e := jcaughtN76677
            l_error := "Failed Setting Shipping address to Billing Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setToBillingAddress()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN76677
            }
        }
    }
    delete_0() {
        try {
            l_success := "Successfully Removed Shipping Address"
            ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).remove_1(this.f_streetAddress.getId_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "remove()")
            }
            return l_success
        } catch Any as jcaughtN77135e {
            jcaughtN77135 := JR.caught(jcaughtN77135e)
            if (JR.instanceOf(jcaughtN77135, "Exception")) {
                l_e := jcaughtN77135
            l_error := "Failed to remove Shipping Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "remove()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN77135
            }
        }
    }
    set_0() {
        try {
            l_success := "Successfully Set Shipping Address"
            ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.f_weblisketSession.getUserName_0()).setDefault_1(this.f_streetAddress.getId_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "set()")
            }
            return l_success
        } catch Any as jcaughtN77614e {
            jcaughtN77614 := JR.caught(jcaughtN77614e)
            if (JR.instanceOf(jcaughtN77614, "Exception")) {
                l_e := jcaughtN77614
            l_error := "Failed to set Shipping Address"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "set()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN77614
            }
        }
    }
}


