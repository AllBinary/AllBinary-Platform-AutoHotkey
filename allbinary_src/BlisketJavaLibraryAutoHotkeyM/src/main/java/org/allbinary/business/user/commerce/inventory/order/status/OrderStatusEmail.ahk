; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.order.status

class OrderStatusEmail extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_abeClientInformation := JNull
    f_orderHistory := JNull
    f_storeFrontInterface := JNull
    f_user := JNull

    initFields_OrderStatusEmail() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_OrderStatusEmail_2(l_abeClientInformation, l_orderHistory) {
        this.jinit_JObject_0()
        this.initFields_OrderStatusEmail()
        this.f_abeClientInformation := l_abeClientInformation
        this.f_orderHistory := l_orderHistory
        l_storeName := l_orderHistory.getStoreName_0()
        this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        this.f_user := UserEntityFactory.getInstance_0().getUser_1(l_orderHistory.getUserName_0())
        return this
    }
    process_0() {
        this.notifyStoreAdmin_0()
        this.notifyUser_0()
    }
    notifyStoreAdmin_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("Order Email", this, "emailStoreAdmin")
            }
            l_adminEmailSubject := (("Order " . this.f_orderHistory.getStatus_0()) . " Attempt")
            l_adminEmailTextBody := ((("Order attempt: " . this.f_orderHistory.getId_0()) . " Preprocessing by: ") . this.f_user.getUserName_0())
            l_adminBasicEmailInfo := AdminEmailInfo().jinit_AdminEmailInfo_2(l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminBasicEmailInfo := StoreEmailInfo().jinit_StoreEmailInfo_3(this.f_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminEmailInfo := EmailInfo().jinit_EmailInfo_1(l_storeAdminBasicEmailInfo)
            l_adminEmailInfo := EmailInfo().jinit_EmailInfo_1(l_adminBasicEmailInfo)
            l_userEmailEventNameData := UserEmailEventNameData.getInstance_1(this.f_orderHistory.getStatus_0())
            l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.f_abeClientInformation, l_userEmailEventNameData)
            l_storeAdminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(l_userEmailEventNameData, this.f_abeClientInformation, this.f_storeFrontInterface)
            l_storeAdminUserEmailEventHandler.receiveEmailInfo_2(l_userEmailEventNameData, l_storeAdminEmailInfo)
            l_adminUserEmailEventHandler.receiveEmailInfo_2(l_userEmailEventNameData, l_adminEmailInfo)
        } catch Any as jcaughtN74663e {
            jcaughtN74663 := JR.caught(jcaughtN74663e)
            if (JR.instanceOf(jcaughtN74663, "Exception")) {
                l_e := jcaughtN74663
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "emailAdmin", l_e)
            }
            } else {
                throw jcaughtN74663
            }
        }
    }
    notifyUser_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("Email User", this, "notifyUser()")
            }
            l_subject := (("Order " . this.f_orderHistory.getStatus_0()) . " Attempt")
            l_textBody := ((("Order attempt: " . this.f_orderHistory.getId_0()) . " Preprocessing by: ") . this.f_user.getUserName_0())
            l_basicEmailInfo := StoreEmailInfo().jinit_StoreEmailInfo_3(this.f_storeFrontInterface, l_subject, l_textBody)
            l_emailInfo := EmailInfo().jinit_EmailInfo_1(l_basicEmailInfo)
            l_userEmailEventNameData := UserEmailEventNameData.getInstance_1(this.f_orderHistory.getStatus_0())
            l_userEmailEventHandler := UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(this.f_abeClientInformation, l_userEmailEventNameData, this.f_user)
            l_userEmailEventHandler.receiveEmailInfo_2(l_userEmailEventNameData, l_emailInfo)
        } catch Any as jcaughtN75670e {
            jcaughtN75670 := JR.caught(jcaughtN75670e)
            if (JR.instanceOf(jcaughtN75670, "Exception")) {
                l_e := jcaughtN75670
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "notifyUser", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN75670
            }
        }
    }
}


