; Generated Code Do Not Modify
; package admin.tags

class StoreFrontsTag extends TableTag {
    f_logUtil := JNull

    initFields_StoreFrontsTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontsTag_0() {
        this.jinit_TableTag_0()
        this.initFields_StoreFrontsTag()
        this.setTagHelperFactory_1(StoreFrontsHelperFactory().jinit_StoreFrontsHelperFactory_0())
        this.setTagRequestHelperFactory_1(StoreFrontsRequestHelperFactory().jinit_StoreFrontsRequestHelperFactory_0())
        return this
    }
    generateSelect_0() {
        try {
            l_anyType := this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("generateSelect", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN69808e {
            jcaughtN69808 := JR.caught(jcaughtN69808e)
            if (JR.instanceOf(jcaughtN69808, "LicensingException")) {
                l_e := jcaughtN69808
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69808, "Exception")) {
                l_e := jcaughtN69808
            l_error := "Failed to generate storefronts select"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateSelect()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN69808
            }
        }
    }
    install_0() {
        try {
            l_anyType := this.getTagRequestHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("install", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70307e {
            jcaughtN70307 := JR.caught(jcaughtN70307e)
            if (JR.instanceOf(jcaughtN70307, "LicensingException")) {
                l_e := jcaughtN70307
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70307, "Exception")) {
                l_e := jcaughtN70307
            l_error := "Failed to generate storefronts select"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateSelect()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70307
            }
        }
    }
    sendStoreCreatedEmails_0() {
        try {
            l_anyType := this.getTagRequestHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("sendStoreCreatedEmails", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70806e {
            jcaughtN70806 := JR.caught(jcaughtN70806e)
            if (JR.instanceOf(jcaughtN70806, "LicensingException")) {
                l_e := jcaughtN70806
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70806, "Exception")) {
                l_e := jcaughtN70806
            l_error := "Failed to send email"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "sendStoreCreatedEmails()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70806
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    l_storeFrontData := StoreFrontData.getInstance_0()
                    if ((this.getCommand_0().compareTo_1(l_storeFrontData.f_SELECT) == 0)) {
                        this.f_pageContext.getOut_0().print_1(this.generateSelect_0())
                    } else if ((this.getCommand_0().compareTo_1(l_storeFrontData.f_INSTALL) == 0)) {
                        this.getPropertiesHashMap_0().put_2("current", this.getCurrent_0())
                        this.getPropertiesHashMap_0().put_2("total", this.getTotal_0())
                        if ((this.getCurrent_0().intValue_0() == this.getTotal_0().intValue_0())) {
                            return TagSupport.f_EVAL_BODY_INCLUDE
                        }
                        this.install_0()
                    } else if ((this.getCommand_0().compareTo_1(l_storeFrontData.f_INSTALL_COMPLETE) == 0)) {
                        this.sendStoreCreatedEmails_0()
                    } else {
                        return super.doStartTag_0()
                    }
                }
            }
            return JR.getStatic(StoreFrontsTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71305e {
            jcaughtN71305 := JR.caught(jcaughtN71305e)
            if (JR.instanceOf(jcaughtN71305, "LicensingException")) {
                l_e := jcaughtN71305
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontsTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71305, "Exception")) {
                l_e := jcaughtN71305
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontsTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71305
            }
        }
    }
}


