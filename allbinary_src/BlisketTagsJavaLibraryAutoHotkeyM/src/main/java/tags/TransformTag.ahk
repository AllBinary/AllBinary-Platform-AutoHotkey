; Generated Code Do Not Modify
; package tags

class TransformTag extends TransformInfoTag {
    f_logUtil := JNull

    initFields_TransformTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformTag_0() {
        this.jinit_TransformInfoTag_1(ViewHelperFactory().jinit_ViewHelperFactory_0())
        this.initFields_TransformTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    jinit_TransformTag_1(l_tagHelperFactoryInterface) {
        this.jinit_TransformInfoTag_1(l_tagHelperFactoryInterface)
        this.initFields_TransformTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    view_0() {
        try {
            l_result := JR.getClass(this.getHelper_0()).getMethod_2("view", JNull).invoke_2(this.getHelper_0(), JNull)
            return l_result
        } catch Any as jcaughtN69233e {
            jcaughtN69233 := JR.caught(jcaughtN69233e)
            if (JR.instanceOf(jcaughtN69233, "Exception")) {
                l_e := jcaughtN69233
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69233
            }
        }
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(("Creating with: `n" . this.getPropertiesHashMap_0().toString_0()), this, this.f_tagStrings.f_DO_START_TAG)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("ViewTag Start For: ")
                l_stringBuffer.append_1(this.getName_0())
                l_stringBuffer.append_1("`nViewFile: ")
                l_stringBuffer.append_1(this.getObjectFile_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
            }
            this.setHelper_0()
            this.f_pageContext.getOut_0().print_1(this.view_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3("Tag End", this, this.f_tagStrings.f_DO_START_TAG)
            }
            return JR.getStatic(TransformTag, "f_SKIP_BODY")
        } catch Any as jcaughtN69564e {
            jcaughtN69564 := JR.caught(jcaughtN69564e)
            if (JR.instanceOf(jcaughtN69564, "LicensingException")) {
                l_e := jcaughtN69564
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(TransformTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN69564, "Exception")) {
                l_e := jcaughtN69564
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(TransformTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN69564
            }
        }
    }
}


