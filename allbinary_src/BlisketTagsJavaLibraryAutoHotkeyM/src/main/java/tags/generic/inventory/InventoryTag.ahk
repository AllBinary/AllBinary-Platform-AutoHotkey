; Generated Code Do Not Modify
; package tags.generic.inventory

class InventoryTag extends StoreValidationTransformTag {
    f_logUtil := JNull

    initFields_InventoryTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InventoryTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_InventoryTag()
        return this
    }
    search_0() {
        try {
            l_anyType := InventoryHelperFactory().jinit_InventoryHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("search", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            this.f_pageContext.getOut_0().print_1(l_result)
        } catch Any as jcaughtN70478e {
            jcaughtN70478 := JR.caught(jcaughtN70478e)
            if (JR.instanceOf(jcaughtN70478, "LicensingException")) {
                l_e := jcaughtN70478
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70478, "Exception")) {
                l_e := jcaughtN70478
            l_error := "Failed to search Inventory by keyword"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "search()", l_e)
            }
            try {
                this.f_pageContext.getOut_0().print_1((l_error . "<br>"))
                this.f_pageContext.getOut_0().print_1((("Exception: " . JR.str(l_e)) . "<br>"))
            } catch Any as jcaughtN70967e {
                jcaughtN70967 := JR.caught(jcaughtN70967e)
                if (JR.instanceOf(jcaughtN70967, "Exception")) {
                    l_e2 := jcaughtN70967
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LICENSINGERROR)) {
                    this.f_logUtil.put_4("Exception in Exception Handling", this, "search()", l_e)
                }
                } else {
                    throw jcaughtN70967
                }
            }
            } else {
                throw jcaughtN70478
            }
        }
    }
    viewSummary_0() {
        try {
            l_anyType := InventoryHelperFactory().jinit_InventoryHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("viewSummary", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            this.f_pageContext.getOut_0().print_1(l_result)
        } catch Any as jcaughtN71280e {
            jcaughtN71280 := JR.caught(jcaughtN71280e)
            if (JR.instanceOf(jcaughtN71280, "LicensingException")) {
                l_e := jcaughtN71280
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71280, "Exception")) {
                l_e := jcaughtN71280
            l_error := "Failed to View Summary"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "viewSummary()", l_e)
            }
            try {
                this.f_pageContext.getOut_0().print_1((l_error . "<br>"))
                this.f_pageContext.getOut_0().print_1((("Exception: " . JR.str(l_e)) . "<br>"))
            } catch Any as jcaughtN71769e {
                jcaughtN71769 := JR.caught(jcaughtN71769e)
                if (JR.instanceOf(jcaughtN71769, "Exception")) {
                    l_e2 := jcaughtN71769
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LICENSINGERROR)) {
                    this.f_logUtil.put_4("Exception in Exception Handling", this, "viewSummary())", l_e)
                }
                } else {
                    throw jcaughtN71769
                }
            }
            } else {
                throw jcaughtN71280
            }
        }
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_SEARCH) == 0)) {
                    this.setName_1("Basic Search Inventory View")
                    this.setObjectFile_1("views.generic.inventory.AutoSearchValidationInventoryView")
                    this.search_0()
                    return JR.getStatic(InventoryTag, "f_EVAL_BODY_INCLUDE")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEWSUMMARY) == 0)) {
                    this.setName_1("Basic Inventory View")
                    this.setObjectFile_1("views.generic.inventory.AutoValidationInventoryView")
                    this.viewSummary_0()
                    return JR.getStatic(InventoryTag, "f_EVAL_BODY_INCLUDE")
                } else if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Basic Inventory View")
                    this.setObjectFile_1("views.generic.inventory.AutoValidationInventoryView")
                    return super.doStartTag_0()
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN72082e {
            jcaughtN72082 := JR.caught(jcaughtN72082e)
            if (JR.instanceOf(jcaughtN72082, "LicensingException")) {
                l_e := jcaughtN72082
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(InventoryTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN72082, "Exception")) {
                l_e := jcaughtN72082
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(InventoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN72082
            }
        }
    }
}


