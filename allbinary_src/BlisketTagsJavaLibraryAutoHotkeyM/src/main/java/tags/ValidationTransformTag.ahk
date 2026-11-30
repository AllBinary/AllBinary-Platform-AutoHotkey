; Generated Code Do Not Modify
; package tags

class ValidationTransformTag extends TransformTag {
    f_logUtil := JNull
    f_xslFile := JNull
    f_logic := false

    initFields_ValidationTransformTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ValidationTransformTag_0() {
        this.jinit_TransformTag_1(ValidatedViewHelperFactory().jinit_ValidatedViewHelperFactory_0())
        this.initFields_ValidationTransformTag()
        this.f_logic := true
        return this
    }
    setXsl_1(l_value) {
        this.f_xslFile := l_value
        this.setTemplateFile_1(this.f_xslFile)
    }
    setLogic_1(l_logic) {
        this.f_logic := l_logic
    }
    isValid_0() {
        try {
            l_helperClass := JR.getClass(this.getHelper_0())
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_IS_VALID, JNull)
            l_result := l_method.invoke_2(this.getHelper_0(), JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN70128e {
            jcaughtN70128 := JR.caught(jcaughtN70128e)
            if (JR.instanceOf(jcaughtN70128, "Exception")) {
                l_e := jcaughtN70128
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70128
            }
        }
    }
    validationInfo_0() {
        try {
            l_addressHelperClass := JR.getClass(this.getHelper_0())
            l_method := l_addressHelperClass.getMethod_2("validationInfo", JNull)
            l_result := l_method.invoke_2(this.getHelper_0(), JNull)
            return l_result
        } catch Any as jcaughtN70560e {
            jcaughtN70560 := JR.caught(jcaughtN70560e)
            if (JR.instanceOf(jcaughtN70560, "Exception")) {
                l_e := jcaughtN70560
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "validationInfo()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70560
            }
        }
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_request := this.f_pageContext.getRequest_0()
                l_stringBuffer.append_1("ValidationViewTag Start For: ")
                l_stringBuffer.append_1(this.getName_0())
                l_stringBuffer.append_1("`nView FIle: ")
                l_stringBuffer.append_1(this.getObjectFile_0())
                l_stringBuffer.append_1("`nRequest URI: ")
                l_stringBuffer.append_1(l_request.getRequestURI_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
            }
            this.setHelper_0()
            if (this.isValid_0()) {
                super.doStartTag_0()
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("View File: ")
                    l_stringBuffer.append_1(this.getObjectFile_0())
                    l_stringBuffer.append_1("`nLogic includes body if true=")
                    l_stringBuffer.appendboolean_1(this.f_logic)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
                }
                if (this.f_logic) {
                    return JR.getStatic(ValidationTransformTag, "f_EVAL_BODY_INCLUDE")
                } else {
                    return JR.getStatic(ValidationTransformTag, "f_SKIP_BODY")
                }
            } else {
                this.f_pageContext.getOut_0().print_1(this.validationInfo_0())
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("View File: ")
                    l_stringBuffer.append_1(this.getObjectFile_0())
                    l_stringBuffer.append_1("`nisValid()=false")
                    l_stringBuffer.append_1("`nLogic skips body if true=")
                    l_stringBuffer.appendboolean_1(this.f_logic)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
                }
                if (this.f_logic) {
                    return JR.getStatic(ValidationTransformTag, "f_SKIP_BODY")
                } else {
                    return JR.getStatic(ValidationTransformTag, "f_EVAL_BODY_INCLUDE")
                }
            }
        } catch Any as jcaughtN70961e {
            jcaughtN70961 := JR.caught(jcaughtN70961e)
            if (JR.instanceOf(jcaughtN70961, "LicensingException")) {
                l_e := jcaughtN70961
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ValidationTransformTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN70961, "Exception")) {
                l_e := jcaughtN70961
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(ValidationTransformTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN70961
            }
        }
    }
    doEndTag_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3("Tag Ended", this, "doEndTag")
        }
        this.f_logic := true
        return super.doEndTag_0()
    }
}


