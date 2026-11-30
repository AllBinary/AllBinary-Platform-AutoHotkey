; Generated Code Do Not Modify
; package admin.tags

class OrderTag extends CustomTagSupport {
    f_logUtil := JNull
    f_command := JNull
    f_storeName := JNull
    f_propertiesHashMap := JNull

    initFields_OrderTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_OrderTag()
        return this
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    process_0() {
        try {
            l_anyType := OrderHelperFactory().jinit_OrderHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_PROCESS, JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN71524e {
            jcaughtN71524 := JR.caught(jcaughtN71524e)
            if (JR.instanceOf(jcaughtN71524, "LicensingException")) {
                l_e := jcaughtN71524
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71524, "Exception")) {
                l_e := jcaughtN71524
            l_error := "Failed to Process Order: "
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            }
            return l_error
            } else {
                throw jcaughtN71524
            }
        }
    }
    setPaymentGateway_0() {
        try {
            l_anyType := OrderHelperFactory().jinit_OrderHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("setPaymentGateway", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN72089e {
            jcaughtN72089 := JR.caught(jcaughtN72089e)
            if (JR.instanceOf(jcaughtN72089, "LicensingException")) {
                l_e := jcaughtN72089
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN72089, "Exception")) {
                l_e := jcaughtN72089
            l_error := "Failed to setPaymentGateway for Order"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setPaymentGateway()", l_e)
            }
            return false
            } else {
                throw jcaughtN72089
            }
        }
    }
    doStartTag_0() {
        try {
            if ((this.f_command != JNull)) {
                this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
                this.f_propertiesHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
                if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESS) == 0)) {
                    this.process_0()
                } else if ((this.f_command.compareTo_1(PaymentGatewayData.f_NAME.toString_0()) == 0)) {
                    if ((JR.eq(this.setPaymentGateway_0(), true))) {
                        return TagSupport.f_EVAL_BODY_INCLUDE
                    }
                }
            }
            return TagSupport.f_SKIP_BODY
        } catch Any as jcaughtN72635e {
            jcaughtN72635 := JR.caught(jcaughtN72635e)
            if (JR.instanceOf(jcaughtN72635, "LicensingException")) {
                l_e := jcaughtN72635
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(OrderTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN72635, "Exception")) {
                l_e := jcaughtN72635
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(OrderTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN72635
            }
        }
    }
}


