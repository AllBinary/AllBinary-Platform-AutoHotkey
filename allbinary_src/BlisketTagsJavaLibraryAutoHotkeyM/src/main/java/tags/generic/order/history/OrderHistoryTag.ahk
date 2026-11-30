; Generated Code Do Not Modify
; package tags.generic.order.history

class OrderHistoryTag extends StoreValidationTransformTag {
    f_logUtil := JNull
    f_status := JNull

    initFields_OrderHistoryTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_OrderHistoryTag()
        return this
    }
    setStatus_1(l_value) {
        this.f_status := l_value
    }
    setOrderStatus_0() {
        try {
            l_anyType := OrderHistoryHelperFactory().jinit_OrderHistoryHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("setOrderStatus", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70850e {
            jcaughtN70850 := JR.caught(jcaughtN70850e)
            if (JR.instanceOf(jcaughtN70850, "LicensingException")) {
                l_e := jcaughtN70850
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70850, "Exception")) {
                l_e := jcaughtN70850
            l_error := "Failed to view order table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setOrderStatus()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70850
            }
        }
    }
    doStartTag_0() {
        try {
            this.setName_1("Basic Order History View")
            this.setObjectFile_1("views.generic.order.history.ValidationView")
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(OrderHistoryData.f_SETSTATUS) == 0)) {
                    this.getPropertiesHashMap_0().put_2(OrderHistoryData.f_STATUS, this.f_status)
                    this.f_pageContext.getOut_0().print_1(this.setOrderStatus_0())
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN71389e {
            jcaughtN71389 := JR.caught(jcaughtN71389e)
            if (JR.instanceOf(jcaughtN71389, "LicensingException")) {
                l_e := jcaughtN71389
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(OrderHistoryTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71389, "Exception")) {
                l_e := jcaughtN71389
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(OrderHistoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71389
            }
        }
    }
}


