; Generated Code Do Not Modify
; package admin.tags

class PaymentTag extends TableTag {
    f_logUtil := JNull
    f_storeName := JNull
    f_propertiesHashMap := JNull

    initFields_PaymentTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentTag_0() {
        this.jinit_TableTag_0()
        this.initFields_PaymentTag()
        this.setTagHelperFactory_1(PaymentHelperFactory().jinit_PaymentHelperFactory_0())
        this.setTagRequestHelperFactory_1(PaymentHelperFactory().jinit_PaymentHelperFactory_0())
        return this
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    select_0() {
        try {
            l_anyType := PaymentHelperFactory().jinit_PaymentHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("select", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN71304e {
            jcaughtN71304 := JR.caught(jcaughtN71304e)
            if (JR.instanceOf(jcaughtN71304, "LicensingException")) {
                l_e := jcaughtN71304
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71304, "Exception")) {
                l_e := jcaughtN71304
            l_error := "Failed to select Payment"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "selectPayment()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN71304
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
                this.f_propertiesHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
                if ((this.getCommand_0() != JNull)) {
                    if ((this.getCommand_0().compareTo_1(PaymentData.f_SELECT) == 0)) {
                        l_output := this.select_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                        }
                        return this.f_EVAL_BODY_INCLUDE
                    } else {
                        return super.doStartTag_0()
                    }
                }
            }
            return JR.getStatic(PaymentTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71839e {
            jcaughtN71839 := JR.caught(jcaughtN71839e)
            if (JR.instanceOf(jcaughtN71839, "LicensingException")) {
                l_e := jcaughtN71839
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(PaymentTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71839, "Exception")) {
                l_e := jcaughtN71839
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(PaymentTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71839
            }
        }
    }
}


