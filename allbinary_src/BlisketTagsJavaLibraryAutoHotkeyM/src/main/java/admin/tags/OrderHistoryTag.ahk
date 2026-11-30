; Generated Code Do Not Modify
; package admin.tags

class OrderHistoryTag extends TableTag {
    f_logUtil := JNull
    f_status := JNull

    initFields_OrderHistoryTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryTag_0() {
        this.jinit_TableTag_0()
        this.initFields_OrderHistoryTag()
        this.setTagHelperFactory_1(OrderHistoryHelperFactory().jinit_OrderHistoryHelperFactory_0())
        this.setTagRequestHelperFactory_1(OrderHistoryRequestHelperFactory().jinit_OrderHistoryRequestHelperFactory_0())
        return this
    }
    setStatus_1(l_value) {
        this.f_status := l_value
    }
    setOrderStatus_0() {
        try {
            l_request := this.f_pageContext.getRequest_0()
            l_anyType := OrderHistoryRequestHelperFactory().jinit_OrderHistoryRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            if ((this.f_status == JNull)) {
                l_helperClass := JR.getClass(l_anyType)
                l_method := l_helperClass.getMethod_2("setOrderStatus", JNull)
                l_result := l_method.invoke_2(l_anyType, JNull)
                return l_result
            } else {
                l_helperClass := JR.getClass(l_anyType)
                l_methodParams := [JR.getClass(this.f_status)]
                l_method := l_helperClass.getMethod_2("setOrderStatus", l_methodParams)
                l_methodArgs := [this.f_status]
                l_result := l_method.invoke_2(l_anyType, l_methodArgs)
                return l_result
            }
        } catch Any as jcaughtN70233e {
            jcaughtN70233 := JR.caught(jcaughtN70233e)
            if (JR.instanceOf(jcaughtN70233, "LicensingException")) {
                l_e := jcaughtN70233
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70233, "Exception")) {
                l_e := jcaughtN70233
            l_error := "Failed to set Order Status"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setOrderStatus()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70233
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    this.getPropertiesHashMap_0().put_2(OrderHistoryData.f_STATUS, this.f_status)
                    if ((this.getCommand_0().compareTo_1(OrderHistoryData.f_SETSTATUS) == 0)) {
                        this.setOrderStatus_0()
                    } else {
                        return super.doStartTag_0()
                    }
                }
            }
            return JR.getStatic(OrderHistoryTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71158e {
            jcaughtN71158 := JR.caught(jcaughtN71158e)
            if (JR.instanceOf(jcaughtN71158, "LicensingException")) {
                l_e := jcaughtN71158
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(OrderHistoryTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71158, "Exception")) {
                l_e := jcaughtN71158
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(OrderHistoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71158
            }
        }
    }
}


