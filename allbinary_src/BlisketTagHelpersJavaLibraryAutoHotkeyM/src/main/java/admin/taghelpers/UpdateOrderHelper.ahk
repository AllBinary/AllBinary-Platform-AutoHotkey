; Generated Code Do Not Modify
; package admin.taghelpers

class UpdateOrderHelper extends TagHelper {
    f_logUtil := JNull
    f_request := JNull
    f_entryId := JNull
    f_orderId := JNull
    f_userName := JNull
    f_storeName := JNull
    f_shipDate := JNull
    f_orderDate := JNull
    f_transDate := JNull
    f_cancelDate := JNull
    f_status := JNull
    f_paymentMethod := JNull
    f_name := JNull
    f_type := JNull
    f_expiration := JNull
    f_number := JNull
    f_encryption := JNull
    f_billingName := JNull
    f_billingStreet := JNull
    f_billingCity := JNull
    f_billingState := JNull
    f_billingCode := JNull
    f_billingCountry := JNull
    f_shippingName := JNull
    f_shippingStreet := JNull
    f_shippingCity := JNull
    f_shippingState := JNull
    f_shippingCode := JNull
    f_shippingCountry := JNull
    f_shippingMethodName := JNull
    f_subTotal := JNull
    f_shippingCost := JNull
    f_tax := JNull
    f_total := JNull
    f_special := JNull
    f_userComment := JNull
    f_userCancelComment := JNull
    f_storeComment := JNull
    f_storeCancelComment := JNull

    initFields_UpdateOrderHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UpdateOrderHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_UpdateOrderHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_entryId := this.f_request.getParameter_1(EntryData.getInstance_0().f_ID)
        this.f_orderId := this.f_request.getParameter_1(OrderData.f_ID)
        this.f_userName := this.f_request.getParameter_1(UserData.f_USERNAME)
        this.f_storeName := this.f_request.getParameter_1(StoreFrontData.getInstance_0().f_NAME)
        this.f_shipDate := this.f_request.getParameter_1(OrderHistoryData.f_SHIPPEDDATE)
        this.f_orderDate := this.f_request.getParameter_1(OrderHistoryData.f_ORDERDATE)
        this.f_transDate := this.f_request.getParameter_1(OrderHistoryData.f_TRANSDATE)
        this.f_cancelDate := this.f_request.getParameter_1(OrderHistoryData.f_CANCELDATE)
        this.f_status := this.f_request.getParameter_1(OrderHistoryData.f_STATUS)
        this.f_paymentMethod := this.f_request.getParameter_1(PaymentData.f_METHOD)
        this.f_name := this.f_request.getParameter_1(PaymentData.f_NAME)
        this.f_type := this.f_request.getParameter_1(PaymentData.f_TYPE)
        this.f_expiration := this.f_request.getParameter_1(PaymentData.f_EXPIRATION)
        this.f_number := this.f_request.getParameter_1(PaymentData.f_NUMBER)
        this.f_encryption := this.f_request.getParameter_1(EntryData.getInstance_0().f_ENCRYPTION)
        this.f_billingName := this.f_request.getParameter_1(BillingAddressData.f_NAME)
        this.f_billingStreet := this.f_request.getParameter_1(BillingAddressData.f_STREET)
        this.f_billingCity := this.f_request.getParameter_1(BillingAddressData.f_CITY)
        this.f_billingState := this.f_request.getParameter_1(BillingAddressData.f_STATE)
        this.f_billingCode := this.f_request.getParameter_1(BillingAddressData.f_CODE)
        this.f_billingCountry := this.f_request.getParameter_1(BillingAddressData.f_COUNTRY)
        this.f_shippingName := this.f_request.getParameter_1(ShippingAddressData.f_NAME)
        this.f_shippingStreet := this.f_request.getParameter_1(ShippingAddressData.f_STREET)
        this.f_shippingCity := this.f_request.getParameter_1(ShippingAddressData.f_CITY)
        this.f_shippingState := this.f_request.getParameter_1(ShippingAddressData.f_STATE)
        this.f_shippingCode := this.f_request.getParameter_1(ShippingAddressData.f_CODE)
        this.f_shippingCountry := this.f_request.getParameter_1(ShippingAddressData.f_COUNTRY)
        this.f_shippingMethodName := this.f_request.getParameter_1(ShippingMethodData.f_NAME)
        this.f_subTotal := this.f_request.getParameter_1(OrderHistoryData.f_SUBTOTAL)
        this.f_shippingCost := this.f_request.getParameter_1(OrderHistoryData.f_SHIPPINGCOST)
        this.f_tax := this.f_request.getParameter_1(OrderHistoryData.f_TAX)
        this.f_total := this.f_request.getParameter_1(OrderHistoryData.f_TOTAL)
        this.f_special := this.f_request.getParameter_1(EntryData.getInstance_0().f_SPECIAL)
        this.f_userComment := this.f_request.getParameter_1(OrderData.f_CUSTOMERCOMMENT)
        this.f_userCancelComment := this.f_request.getParameter_1(OrderData.f_CUSTOMERCANCELCOMMENT)
        this.f_storeComment := this.f_request.getParameter_1(OrderData.f_STORECOMMENT)
        this.f_storeCancelComment := this.f_request.getParameter_1(OrderData.f_STORECANCELCOMMENT)
    }
    update_0() {
        try {
            l_success := "Successful update"
            l_orderHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_whereHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_orderHashMap.put_2(EntryData.getInstance_0().f_ID, this.f_entryId)
            l_orderHashMap.put_2(OrderData.f_ID, this.f_orderId)
            l_orderHashMap.put_2(UserData.f_USERNAME, this.f_userName)
            l_orderHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
            l_orderHashMap.put_2(OrderHistoryData.f_SHIPPEDDATE, this.f_shipDate)
            l_orderHashMap.put_2(OrderHistoryData.f_ORDERDATE, this.f_orderDate)
            l_orderHashMap.put_2(OrderHistoryData.f_TRANSDATE, this.f_transDate)
            l_orderHashMap.put_2(OrderHistoryData.f_CANCELDATE, this.f_cancelDate)
            l_orderHashMap.put_2(OrderHistoryData.f_STATUS, this.f_status)
            l_orderHashMap.put_2(PaymentData.f_METHOD, this.f_paymentMethod)
            l_orderHashMap.put_2(PaymentData.f_NAME, this.f_name)
            l_orderHashMap.put_2(PaymentData.f_TYPE, this.f_type)
            l_orderHashMap.put_2(PaymentData.f_EXPIRATION, this.f_expiration)
            l_orderHashMap.put_2(BillingAddressData.f_NAME, this.f_billingName)
            l_orderHashMap.put_2(BillingAddressData.f_STREET, this.f_billingStreet)
            l_orderHashMap.put_2(BillingAddressData.f_CITY, this.f_billingCity)
            l_orderHashMap.put_2(BillingAddressData.f_STATE, this.f_billingState)
            l_orderHashMap.put_2(BillingAddressData.f_CODE, this.f_billingCode)
            l_orderHashMap.put_2(BillingAddressData.f_COUNTRY, this.f_billingCountry)
            l_orderHashMap.put_2(ShippingAddressData.f_NAME, this.f_shippingName)
            l_orderHashMap.put_2(ShippingAddressData.f_STREET, this.f_shippingStreet)
            l_orderHashMap.put_2(ShippingAddressData.f_CITY, this.f_shippingCity)
            l_orderHashMap.put_2(ShippingAddressData.f_STATE, this.f_shippingState)
            l_orderHashMap.put_2(ShippingAddressData.f_CODE, this.f_shippingCode)
            l_orderHashMap.put_2(ShippingAddressData.f_COUNTRY, this.f_shippingCountry)
            l_orderHashMap.put_2(ShippingMethodData.f_NAME, this.f_shippingMethodName)
            l_orderHashMap.put_2(OrderHistoryData.f_SUBTOTAL, this.f_subTotal)
            l_orderHashMap.put_2(OrderHistoryData.f_SHIPPINGCOST, this.f_shippingCost)
            l_orderHashMap.put_2(OrderHistoryData.f_TAX, this.f_tax)
            l_orderHashMap.put_2(OrderHistoryData.f_TOTAL, this.f_total)
            l_orderHashMap.put_2(EntryData.getInstance_0().f_SPECIAL, this.f_special)
            l_orderHashMap.put_2(OrderData.f_CUSTOMERCOMMENT, this.f_userComment)
            l_orderHashMap.put_2(OrderData.f_CUSTOMERCANCELCOMMENT, this.f_userCancelComment)
            l_orderHashMap.put_2(OrderData.f_STORECOMMENT, this.f_storeComment)
            l_orderHashMap.put_2(OrderData.f_STORECANCELCOMMENT, this.f_storeCancelComment)
            l_whereHashMap.put_2(OrderData.f_ID, this.f_orderId)
            OrderHistoryEntityFactory.getInstance_0().update_2(l_whereHashMap, l_orderHashMap)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "update()")
            }
            return l_success
        } catch Any as jcaughtN74873e {
            jcaughtN74873 := JR.caught(jcaughtN74873e)
            if (JR.instanceOf(jcaughtN74873, "Exception")) {
                l_e := jcaughtN74873
            l_error := "Failed to update order table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "update()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74873
            }
        }
    }
}


