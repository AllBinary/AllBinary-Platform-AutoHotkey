; Generated Code Do Not Modify
; package admin.taghelpers

class OrderItemsRequestHelper extends TagHelper {
    f_logUtil := JNull
    f_request := JNull
    f_id := JNull
    f_groupId := JNull
    f_status := JNull

    initFields_OrderItemsRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderItemsRequestHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_OrderItemsRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(OrderData.f_ID)
        this.f_groupId := this.f_request.getParameter_1(ShippingMethodData.f_GROUP)
        this.f_status := this.f_request.getParameter_1(OrderHistoryData.f_STATUS)
    }
    setOrderStatus_1(l_newStatus) {
        try {
            if ((l_newStatus == JNull)) {
                l_newStatus := this.f_status
            }
            l_success := ("Status successfully set to: " . l_newStatus)
            OrderItemsEntityFactory.getInstance_0().setStatus_3(this.f_id, this.f_groupId, l_newStatus)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "setOrderStatus(newStatus)")
            }
            return l_success
        } catch Any as jcaughtN69834e {
            jcaughtN69834 := JR.caught(jcaughtN69834e)
            if (JR.instanceOf(jcaughtN69834, "Exception")) {
                l_e := jcaughtN69834
            l_error := "Failed to view order table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setOrderStatus(newStatus)", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69834
            }
        }
    }
    setOrderStatus_0() {
        try {
            l_success := ("Status successfully set to: " . this.f_status)
            OrderItemsEntityFactory.getInstance_0().setStatus_3(this.f_id, this.f_groupId, this.f_status)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "setOrderStatus(newStatus)")
            }
            return l_success
        } catch Any as jcaughtN70360e {
            jcaughtN70360 := JR.caught(jcaughtN70360e)
            if (JR.instanceOf(jcaughtN70360, "Exception")) {
                l_e := jcaughtN70360
            l_error := "Failed to view order table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setOrderStatus(newStatus)", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70360
            }
        }
    }
}


