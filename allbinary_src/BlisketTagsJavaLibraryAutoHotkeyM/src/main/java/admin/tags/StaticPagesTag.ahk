; Generated Code Do Not Modify
; package admin.tags

class StaticPagesTag extends TableTag {
    f_logUtil := JNull
    f_xslFile := JNull

    initFields_StaticPagesTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StaticPagesTag_0() {
        this.jinit_TableTag_0()
        this.initFields_StaticPagesTag()
        this.setTagHelperFactory_1(StaticPagesHelperFactory().jinit_StaticPagesHelperFactory_0())
        this.setTagRequestHelperFactory_1(StaticPagesRequestHelperFactory().jinit_StaticPagesRequestHelperFactory_0())
        return this
    }
    setXsl_1(l_value) {
        this.f_xslFile := l_value
    }
    generateStaticPages_0() {
        try {
            l_anyType := StaticPagesRequestHelperFactory().jinit_StaticPagesRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("generateStaticPages", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70259e {
            jcaughtN70259 := JR.caught(jcaughtN70259e)
            if (JR.instanceOf(jcaughtN70259, "LicensingException")) {
                l_e := jcaughtN70259
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70259, "Exception")) {
                l_e := jcaughtN70259
            l_error := "Failed to generate staticpages table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateStaticPages()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70259
            }
        }
    }
    makePublic_0() {
        try {
            l_anyType := StaticPagesRequestHelperFactory().jinit_StaticPagesRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("makePublic", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70801e {
            jcaughtN70801 := JR.caught(jcaughtN70801e)
            if (JR.instanceOf(jcaughtN70801, "LicensingException")) {
                l_e := jcaughtN70801
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70801, "Exception")) {
                l_e := jcaughtN70801
            l_error := "Failed to makePublic"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "makePublic()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70801
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    if ((this.getCommand_0().compareTo_1(SearchData.f_GENERATESTATICPAGES) == 0)) {
                        this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_TEMPLATEFILENAME, this.f_xslFile)
                        l_output := this.generateStaticPages_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1(l_output)
                        }
                    } else if ((this.getCommand_0().compareTo_1(SearchData.f_MAKEPUBLIC) == 0)) {
                        l_output := this.makePublic_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1(l_output)
                        }
                    } else {
                        return super.doStartTag_0()
                    }
                }
            }
            return JR.getStatic(StaticPagesTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71339e {
            jcaughtN71339 := JR.caught(jcaughtN71339e)
            if (JR.instanceOf(jcaughtN71339, "LicensingException")) {
                l_e := jcaughtN71339
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StaticPagesTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71339, "Exception")) {
                l_e := jcaughtN71339
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StaticPagesTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71339
            }
        }
    }
}


