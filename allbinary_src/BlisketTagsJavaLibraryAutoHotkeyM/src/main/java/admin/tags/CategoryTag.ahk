; Generated Code Do Not Modify
; package admin.tags

class CategoryTag extends TableTag {
    f_logUtil := JNull
    f_xsl := JNull

    initFields_CategoryTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryTag_0() {
        this.jinit_TableTag_0()
        this.initFields_CategoryTag()
        this.setTagHelperFactory_1(CategoryHelperFactory().jinit_CategoryHelperFactory_0())
        this.setTagRequestHelperFactory_1(CategoryRequestHelperFactory().jinit_CategoryRequestHelperFactory_0())
        return this
    }
    setXsl_1(l_value) {
        this.f_xsl := l_value
    }
    viewCategory_0() {
        try {
            l_anyType := CategoryRequestHelperFactory().jinit_CategoryRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("viewCategory", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70200e {
            jcaughtN70200 := JR.caught(jcaughtN70200e)
            if (JR.instanceOf(jcaughtN70200, "LicensingException")) {
                l_e := jcaughtN70200
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70200, "Exception")) {
                l_e := jcaughtN70200
            l_error := "Failed to view a Category"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "viewCategory()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70200
            }
        }
    }
    viewCategories_0() {
        try {
            l_anyType := CategoryRequestHelperFactory().jinit_CategoryRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("viewCategories", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN70738e {
            jcaughtN70738 := JR.caught(jcaughtN70738e)
            if (JR.instanceOf(jcaughtN70738, "LicensingException")) {
                l_e := jcaughtN70738
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70738, "Exception")) {
                l_e := jcaughtN70738
            l_error := "Failed to view a Categories"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "viewCategories()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70738
            }
        }
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != JNull)) {
                    this.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_TEMPLATEFILENAME, this.f_xsl)
                    if ((this.getCommand_0().compareTo_1(CategoryData.getInstance_0().f_VIEW) == 0)) {
                        l_output := this.viewCategory_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1(l_output)
                        }
                    } else if ((this.getCommand_0().compareTo_1(CategoryData.getInstance_0().f_VIEW) == 0)) {
                        l_output := this.viewCategories_0()
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGEXTRAOUTPUT)) {
                            this.f_pageContext.getOut_0().print_1(l_output)
                        }
                    } else {
                        return super.doStartTag_0()
                    }
                }
            }
            return JR.getStatic(CategoryTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71276e {
            jcaughtN71276 := JR.caught(jcaughtN71276e)
            if (JR.instanceOf(jcaughtN71276, "LicensingException")) {
                l_e := jcaughtN71276
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(CategoryTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71276, "Exception")) {
                l_e := jcaughtN71276
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(CategoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71276
            }
        }
    }
}


