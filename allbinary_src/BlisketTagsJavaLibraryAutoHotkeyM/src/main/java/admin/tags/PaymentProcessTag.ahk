; Generated Code Do Not Modify
; package admin.tags

class PaymentProcessTag extends StoreValidationTransformTag {
    f_logUtil := JNull

    initFields_PaymentProcessTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentProcessTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_PaymentProcessTag()
        return this
    }
    process_0() {
        try {
            l_anyType := PaymentProcessHelperFactory().jinit_PaymentProcessHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_PROCESS, JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70177e {
            jcaughtN70177 := JR.caught(jcaughtN70177e)
            if (JR.instanceOf(jcaughtN70177, "LicensingException")) {
                l_e := jcaughtN70177
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LICENSINGERROR)) {
                this.f_logUtil.put_4("LicensingException", this, this.f_commonStrings.f_PROCESS, l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70177, "Exception")) {
                l_e := jcaughtN70177
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70177
            }
        }
    }
    doStartTag_0() {
        try {
            if ((((this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEORDEREVALBODYONERROR) == 0) || (this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEORDERANDEVALBODY) == 0)) || (this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                this.f_pageContext.getOut_0().print_1((JR.str(this.process_0()) . "<br />"))
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_AUTHORIZEORDEREVALBODYONERROR) == 0)) {
                    return this.f_SKIP_BODY
                } else {
                    return this.f_EVAL_BODY_INCLUDE
                }
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("No Such Payment Processing Command"))
            }
        } catch Any as jcaughtN70841e {
            jcaughtN70841 := JR.caught(jcaughtN70841e)
            if (JR.instanceOf(jcaughtN70841, "Exception")) {
                l_e := jcaughtN70841
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(PaymentProcessTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN70841
            }
        }
    }
}


