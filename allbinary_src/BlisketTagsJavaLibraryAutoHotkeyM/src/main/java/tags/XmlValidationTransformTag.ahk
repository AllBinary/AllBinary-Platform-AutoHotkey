; Generated Code Do Not Modify
; package tags

class XmlValidationTransformTag extends TransformTag {
    f_logUtil := JNull

    initFields_XmlValidationTransformTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_XmlValidationTransformTag_0() {
        this.jinit_TransformTag_0()
        this.initFields_XmlValidationTransformTag()
        return this
    }
    isValid_0() {
        try {
            l_helperClass := JR.getClass(this.getHelper_0())
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_IS_VALID, JNull)
            l_result := l_method.invoke_2(this.getHelper_0(), JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN69678e {
            jcaughtN69678 := JR.caught(jcaughtN69678e)
            if (JR.instanceOf(jcaughtN69678, "Exception")) {
                l_e := jcaughtN69678
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69678
            }
        }
    }
    doStartTag_0() {
        try {
            this.setHelper_0()
            if (this.isValid_0()) {
                super.doStartTag_0()
                return this.f_EVAL_BODY_INCLUDE
            } else {
                super.doStartTag_0()
                return this.f_SKIP_BODY
            }
        } catch Any as jcaughtN70110e {
            jcaughtN70110 := JR.caught(jcaughtN70110e)
            if (JR.instanceOf(jcaughtN70110, "LicensingException")) {
                l_e := jcaughtN70110
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(XmlValidationTransformTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN70110, "Exception")) {
                l_e := jcaughtN70110
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(XmlValidationTransformTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN70110
            }
        }
    }
}


