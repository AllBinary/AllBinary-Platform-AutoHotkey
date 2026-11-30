; Generated Code Do Not Modify
; package tags

class StoreWorkFlowTag extends HelperTag {
    f_logUtil := JNull
    f_viewName := JNull
    f_viewFile := JNull

    initFields_StoreWorkFlowTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreWorkFlowTag_0() {
        this.jinit_HelperTag_1(StoreTagWorkFlowHelperFactory().jinit_StoreTagWorkFlowHelperFactory_0())
        this.initFields_StoreWorkFlowTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    setName_1(l_value) {
        this.f_viewName := l_value
        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_NAME, this.f_viewName)
    }
    process_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_PROCESS)
            }
            l_helperClass := JR.getClass(this.getHelper_0())
            l_method := l_helperClass.getMethod_2(this.f_commonStrings.f_PROCESS, JNull)
            l_result := l_method.invoke_2(this.getHelper_0(), JNull)
            return l_result.intValue_0()
        } catch Any as jcaughtN70109e {
            jcaughtN70109 := JR.caught(jcaughtN70109e)
            if (JR.instanceOf(jcaughtN70109, "Exception")) {
                l_e := jcaughtN70109
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70109
            }
        }
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_tagStrings.f_DO_START_TAG)
            }
            this.setHelper_0()
            return this.process_0()
        } catch Any as jcaughtN70674e {
            jcaughtN70674 := JR.caught(jcaughtN70674e)
            if (JR.instanceOf(jcaughtN70674, "LicensingException")) {
                l_e := jcaughtN70674
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreWorkFlowTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN70674, "Exception")) {
                l_e := jcaughtN70674
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreWorkFlowTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN70674
            }
        }
    }
}


