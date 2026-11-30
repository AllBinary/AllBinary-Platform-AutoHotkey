; Generated Code Do Not Modify
; package admin.taghelpers

class ShippingHelper extends TagHelper {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_storeFrontInterface := JNull
    f_propertiesHashMap := JNull
    f_pageContext := JNull
    f_request := JNull
    f_shippingType := JNull

    initFields_ShippingHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ShippingHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_ShippingHelper()
        this.f_pageContext := l_pageContext
        this.f_request := l_pageContext.getRequest_0()
        l_storeName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((l_storeName != JNull)) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        }
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_shippingType := this.f_request.getParameter_1(ShippingMethodData.f_NAME)
    }
    setShippingType_0() {
        try {
            l_success := "Successfully Set Shipping Type"
            l_order := this.f_weblisketSession.getOrder_0()
            l_order.setShippingMethod_1(this.f_shippingType)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "setShippingType()")
            }
            return l_success
        } catch Any as jcaughtN71257e {
            jcaughtN71257 := JR.caught(jcaughtN71257e)
            if (JR.instanceOf(jcaughtN71257, "Exception")) {
                l_e := jcaughtN71257
            l_error := "Failed to view Shipping Type"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setShippingType()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71257
            }
        }
    }
}


