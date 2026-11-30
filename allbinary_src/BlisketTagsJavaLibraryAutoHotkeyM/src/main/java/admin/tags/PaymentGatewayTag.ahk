; Generated Code Do Not Modify
; package admin.tags

class PaymentGatewayTag extends TableTag {
    f_logUtil := JNull

    initFields_PaymentGatewayTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentGatewayTag_0() {
        this.jinit_TableTag_0()
        this.initFields_PaymentGatewayTag()
        this.setTagHelperFactory_1(PaymentGatewayHelperFactory().jinit_PaymentGatewayHelperFactory_0())
        this.setTagRequestHelperFactory_1(PaymentGatewayHelperFactory().jinit_PaymentGatewayHelperFactory_0())
        return this
    }
    process_0() {
        try {
            l_anyType := PaymentGatewayHelperFactory().jinit_PaymentGatewayHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_PROCESS, JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70141e {
            jcaughtN70141 := JR.caught(jcaughtN70141e)
            if (JR.instanceOf(jcaughtN70141, "LicensingException")) {
                l_e := jcaughtN70141
            this.f_logUtil.put_4("LicensingException", this, this.f_commonStrings.f_PROCESS, l_e)
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70141, "Exception")) {
                l_e := jcaughtN70141
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70141
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((((this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEORDEREVALBODYONERROR) == 0) || (this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEORDERANDEVALBODY) == 0)) || (this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                    l_output := this.process_0()
                    if (true) {
                        this.f_pageContext.getOut_0().print_1((l_output . "<br />"))
                    }
                    if ((this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEORDEREVALBODYONERROR) == 0)) {
                        return this.f_SKIP_BODY
                    } else {
                        return this.f_EVAL_BODY_INCLUDE
                    }
                } else {
                    return super.doStartTag_0()
                }
            }
            return JR.getStatic(PaymentGatewayTag, "f_SKIP_BODY")
        } catch Any as jcaughtN70743e {
            jcaughtN70743 := JR.caught(jcaughtN70743e)
            if (JR.instanceOf(jcaughtN70743, "Exception")) {
                l_e := jcaughtN70743
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(PaymentGatewayTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN70743
            }
        }
    }
}


