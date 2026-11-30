; Generated Code Do Not Modify
; package admin.taghelpers

class StoreFrontsRequestHelper extends ModifyTable {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_pageContext := JNull
    f_request := JNull
    f_weblisketSession := JNull
    f_storeName := JNull
    f_modifyingStoreFrontInterface := JNull
    f_portion := JNull

    initFields_StoreFrontsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_StoreFrontsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_ModifyTable_0()
        this.initFields_StoreFrontsRequestHelper()
        this.f_pageContext := l_pageContext
        this.f_request := l_pageContext.getRequest_0()
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.f_portion := Portion().jinit_Portion_1(l_hashMap)
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_storeName := this.f_weblisketSession.getStoreName_0()
        this.f_modifyingStoreFrontInterface := StoreFront().jinit_StoreFront_1(this.f_request)
    }
    update_0() {
        try {
            l_success := "Updated Successfully"
            l_hashMapData := this.f_modifyingStoreFrontInterface.toHashMap_0()
            StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().update_1(l_hashMapData)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN73959e {
            jcaughtN73959 := JR.caught(jcaughtN73959e)
            if (JR.instanceOf(jcaughtN73959, "Exception")) {
                l_e := jcaughtN73959
            l_error := "Failed to update storefronts table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73959
            }
        }
    }
    sendStoreCreatedEmails_0() {
        l_storeManagerEmailSubject := ("Store Manager Nofification For Store: " . this.f_modifyingStoreFrontInterface.getName_0())
        l_adminEmailSubject := ("Admin Notification For Store: " . this.f_modifyingStoreFrontInterface.getName_0())
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Store Created: ")
        l_stringBuffer.append_1(this.f_modifyingStoreFrontInterface.getName_0())
        l_stringBuffer.append_1("`n`n")
        l_stringBuffer.append_1("Click here for the Admin Interface:`n")
        l_stringBuffer.append_1(this.f_modifyingStoreFrontInterface.getCurrentHomeHostName_0())
        l_stringBuffer.append_1("/admin/login.jsp`n`n")
        l_stringBuffer.append_1("Goto Your Store:`n")
        l_stringBuffer.append_1(this.f_modifyingStoreFrontInterface.getCurrentHomeHostName_0())
        l_stringBuffer.append_1(this.f_modifyingStoreFrontInterface.getName_0())
        l_stringBuffer.append_1("/index.jsp")
        l_stringBuffer.append_1("`n`n")
        l_stringBuffer.append_1("UserName: ")
        l_stringBuffer.append_1(this.f_weblisketSession.getUserName_0())
        l_adminEmailTextBody := l_stringBuffer.toString_0()
        l_adminBasicEmailInfo := AdminEmailInfo().jinit_AdminEmailInfo_2(l_adminEmailSubject, l_adminEmailTextBody)
        l_storeAdminBasicEmailInfo := StoreEmailInfo().jinit_StoreEmailInfo_3(this.f_modifyingStoreFrontInterface, l_storeManagerEmailSubject, l_adminEmailTextBody)
        l_storeAdminEmailInfo := EmailInfo().jinit_EmailInfo_1(l_storeAdminBasicEmailInfo)
        l_adminEmailInfo := EmailInfo().jinit_EmailInfo_1(l_adminBasicEmailInfo)
        l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.f_abeClientInformation, UserEmailEventNameData.f_STORECREATED)
        l_storeAdminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(UserEmailEventNameData.f_STORECREATED, this.f_abeClientInformation, this.f_modifyingStoreFrontInterface)
        l_storeAdminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_STORECREATED, l_storeAdminEmailInfo)
        l_adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_STORECREATED, l_adminEmailInfo)
    }
    install_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Intall StoreFront Successfully: ")
            l_stringBuffer.appendint_1(this.f_portion.getCurrent_0().intValue_0())
            l_stringBuffer.append_1(" of ")
            l_stringBuffer.appendint_1(this.f_portion.getTotal_0().intValue_0())
            l_success := l_stringBuffer.toString_0()
            this.f_modifyingStoreFrontInterface.install_2(this.f_portion.getCurrent_0().intValue_0(), this.f_portion.getTotal_0().intValue_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "install()")
            }
            return l_success
        } catch Any as jcaughtN75613e {
            jcaughtN75613 := JR.caught(jcaughtN75613e)
            if (JR.instanceOf(jcaughtN75613, "Exception")) {
                l_e := jcaughtN75613
            l_error := "Failed to Install storefront"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "install()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75613
            }
        }
    }
    insert_0() {
        try {
            l_success := "Added Successfully"
            l_values := this.f_modifyingStoreFrontInterface.toVector_0()
            StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().insert_1(l_values)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "insert()")
            }
            return l_success
        } catch Any as jcaughtN76286e {
            jcaughtN76286 := JR.caught(jcaughtN76286e)
            if (JR.instanceOf(jcaughtN76286, "Exception")) {
                l_e := jcaughtN76286
            l_error := "Failed to add storefront"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insert()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN76286
            }
        }
    }
    delete_0() {
        try {
            l_success := "Delete Successfully"
            StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().delete_1(this.f_storeName)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "delete()")
            }
            return l_success
        } catch Any as jcaughtN76767e {
            jcaughtN76767 := JR.caught(jcaughtN76767e)
            if (JR.instanceOf(jcaughtN76767, "Exception")) {
                l_e := jcaughtN76767
            l_error := "Failed to delete storefronts table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "delete()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN76767
            }
        }
    }
}


