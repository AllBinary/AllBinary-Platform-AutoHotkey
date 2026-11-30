; Generated Code Do Not Modify
; package taghelpers

class OrderHistoryHelper extends TagHelper {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_storeFrontInterface := JNull
    f_propertiesHashMap := JNull
    f_pageContext := JNull
    f_request := JNull
    f_streetAddress := JNull
    f_id := JNull
    f_groupId := JNull
    f_status := JNull
    f_newStatus := JNull

    initFields_OrderHistoryHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_OrderHistoryHelper()
        this.f_propertiesHashMap := l_propertiesHashMap
        this.f_pageContext := l_pageContext
        this.f_request := l_pageContext.getRequest_0()
        l_storeName := l_propertiesHashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        this.f_newStatus := l_propertiesHashMap.get_1(OrderHistoryData.f_STATUS)
        if ((l_storeName != JNull)) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        }
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(OrderData.f_ID)
        this.f_groupId := this.f_request.getParameter_1(ShippingMethodData.f_GROUP)
        if ((this.f_newStatus == JNull)) {
            this.f_newStatus := this.f_request.getParameter_1(OrderHistoryData.f_STATUS)
        }
    }
    setOrderStatus_0() {
        try {
            l_success := ("Status successfully set to: " . this.f_status)
            l_orderReviewInterface := OrderHistoryFactory.getInstance_1(this.f_id)
            l_status := l_orderReviewInterface.getStatus_0()
            if ((l_status.compareTo_1(OrderHistoryData.f_CANCELLED) == 0)) {
                return (("Order " . this.f_id) . " Already Cancelled<br/>")
            } else if ((l_status.compareTo_1(OrderHistoryData.f_SHIPPED) == 0)) {
                return (("Order " . this.f_id) . " Already Shipped. You can't cancel a shipped order.<br/>")
            } else if ((l_status.compareTo_1(OrderHistoryData.f_PREPROCESSING) == 0)) {
                return (("Order " . this.f_id) . " has been cancelled.<br/>")
            } else if ((l_status.compareTo_1(OrderHistoryData.f_PARTIALLYSHIPPED) == 0)) {
                return (("Order " . this.f_id) . " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>")
            } else if ((l_status.compareTo_1(OrderHistoryData.f_PROCESSING) == 0)) {
                l_orderHistoryEntityInterface := OrderHistoryEntityFactory.getInstance_0()
                l_orderHistoryEntityInterface.setStatus_2(this.f_id, this.f_newStatus)
                return (("Order " . this.f_id) . " has been cancelled.<br/>")
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "setOrderStatus()")
            }
            return "Error Setting Order Status"
        } catch Any as jcaughtN74530e {
            jcaughtN74530 := JR.caught(jcaughtN74530e)
            if (JR.instanceOf(jcaughtN74530, "Exception")) {
                l_e := jcaughtN74530
            l_error := "Failed to set order status"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setOrderStatus()", l_e)
            }
            return ((((l_error . "<br/>") . "Exception: ") . JR.str(l_e)) . "<br/>")
            } else {
                throw jcaughtN74530
            }
        }
    }
}


