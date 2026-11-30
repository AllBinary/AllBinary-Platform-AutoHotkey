; Generated Code Do Not Modify
; package admin.taghelpers

class OrderHistoryRequestHelper extends TagHelper {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_request := JNull
    f_id := JNull
    f_groupId := JNull
    f_status := JNull

    initFields_OrderHistoryRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_OrderHistoryRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_OrderHistoryRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(OrderData.f_ID)
        this.f_groupId := this.f_request.getParameter_1(ShippingMethodData.f_GROUP)
        this.f_status := this.f_request.getParameter_1(OrderHistoryData.f_STATUS)
    }
    setOrderStatus_0() {
        try {
            if ((this.f_groupId.compareTo_1(CommonPhoneStrings.getInstance_0().f_ZERO) != 0)) {
                if (OrderItemsEntityFactory.getInstance_0().isEverythingShipped_1(this.f_id)) {
                    this.f_status := OrderHistoryData.f_SHIPPED
                } else {
                    this.f_status := OrderHistoryData.f_PARTIALLYSHIPPED
                }
            }
            l_success := ("Status successfully set to: " . this.f_status)
            OrderHistoryEntityFactory.getInstance_0().setStatus_2(this.f_id, this.f_status)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Success", this, "setOrderStatus()")
            }
            return l_success
        } catch Any as jcaughtN73752e {
            jcaughtN73752 := JR.caught(jcaughtN73752e)
            if (JR.instanceOf(jcaughtN73752, "Exception")) {
                l_e := jcaughtN73752
            l_error := "Failed to set order status"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setOrderStatus()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN73752
            }
        }
    }
    setOrderStatus_1(l_newStatus) {
        try {
            if ((l_newStatus == JNull)) {
                l_newStatus := this.f_status
            }
            l_success := ("Status successfully set to: " . l_newStatus)
            OrderHistoryEntityFactory.getInstance_0().setStatus_2(this.f_id, l_newStatus)
            l_orderHistory := OrderHistoryEntityFactory.getInstance_0().getOrder_1(this.f_id)
            OrderStatusEmail().jinit_OrderStatusEmail_2(this.f_abeClientInformation, l_orderHistory).process_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Success", this, "setOrderStatus()")
            }
            return l_success
        } catch Any as jcaughtN74399e {
            jcaughtN74399 := JR.caught(jcaughtN74399e)
            if (JR.instanceOf(jcaughtN74399, "Exception")) {
                l_e := jcaughtN74399
            l_error := "Failed to view order table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setOrderStatus(newStatus)", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74399
            }
        }
    }
}


