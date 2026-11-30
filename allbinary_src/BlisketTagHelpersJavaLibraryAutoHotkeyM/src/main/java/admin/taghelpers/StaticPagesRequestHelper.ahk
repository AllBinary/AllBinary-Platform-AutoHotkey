; Generated Code Do Not Modify
; package admin.taghelpers

class StaticPagesRequestHelper extends AbContext {
    static jinterfaces := " TagHelperInterface "
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_request := JNull
    f_storeName := JNull
    f_searchParams := JNull
    f_xslFile := JNull

    initFields_StaticPagesRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_StaticPagesRequestHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
        this.initFields_StaticPagesRequestHelper()
        this.f_request := l_pageContext.getRequest_0()
        this.f_xslFile := l_propertiesHashMap.get_1(TransformInfoData.getInstance_0().f_TEMPLATEFILENAME)
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_storeName := this.f_request.getParameter_1(StoreFrontData.getInstance_0().f_NAME)
        this.f_searchParams := SearchParams().jinit_SearchParams_1(this.f_request)
    }
    email_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3("Generated Static Pages Notification Email", this, "email")
            }
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.f_storeName)
            l_adminEmailSubject := "Generated Static Pages Email Notification"
            l_adminEmailTextBody := ("Generated static pages for store: " . this.f_storeName)
            l_adminBasicEmailInfo := AdminEmailInfo().jinit_AdminEmailInfo_2(l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminBasicEmailInfo := StoreEmailInfo().jinit_StoreEmailInfo_3(l_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody)
            l_storeAdminEmailInfo := EmailInfo().jinit_EmailInfo_1(l_storeAdminBasicEmailInfo)
            l_adminEmailInfo := EmailInfo().jinit_EmailInfo_1(l_adminBasicEmailInfo)
            l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.f_abeClientInformation, UserEmailEventNameData.f_STOREGENERATINGSTATICPAGES)
            l_storeAdminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(UserEmailEventNameData.f_STOREGENERATINGSTATICPAGES, this.f_abeClientInformation, l_storeFrontInterface)
            l_storeAdminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_STOREGENERATINGSTATICPAGES, l_storeAdminEmailInfo)
            l_adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_STOREGENERATINGSTATICPAGES, l_adminEmailInfo)
        } catch Any as jcaughtN74099e {
            jcaughtN74099 := JR.caught(jcaughtN74099e)
            if (JR.instanceOf(jcaughtN74099, "Exception")) {
                l_e := jcaughtN74099
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "email", l_e)
            }
            } else {
                throw jcaughtN74099
            }
        }
    }
    generateStaticPages_0() {
        try {
            l_contentType := AcceptableResponseGenerator.getInstance_0().get_1(this.f_request)
            l_searchRequest := SearchRequest().jinit_SearchRequest_6(JNull, this.f_searchParams, this.f_xslFile, l_contentType, this.getPropertiesHashMap_0(), this.getPageContext_0())
            l_success := ProductListingFactory.getInstance_1(l_searchRequest).generateAll_1(this.f_storeName)
            this.email_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "generateStaticPages()")
            }
            return l_success
        } catch Any as jcaughtN75050e {
            jcaughtN75050 := JR.caught(jcaughtN75050e)
            if (JR.instanceOf(jcaughtN75050, "Exception")) {
                l_e := jcaughtN75050
            l_error := "Failed to generate staticpages table"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateStaticPages()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75050
            }
        }
    }
    makePublic_0() {
        try {
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.f_storeName)
            l_fromAbPath := AbPath().jinit_AbPath_2((l_storeFrontInterface.getTestHtmlPath_0() . l_storeFrontInterface.getStaticPath_0()), StringUtil.getInstance_0().f_EMPTY_STRING)
            l_toAbPath := AbPath().jinit_AbPath_2((((URLGLOBALS.getWebappPath_0() . l_storeFrontInterface.getName_0()) . AbPathData.getInstance_0().f_SEPARATOR) . l_storeFrontInterface.getStaticPath_0()), StringUtil.getInstance_0().f_EMPTY_STRING)
            FileUtil.getInstance_0().copy_2(l_fromAbPath, l_toAbPath)
            l_success := "Made Public"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(l_success, this, "makePublic()")
            }
            return l_success
        } catch Any as jcaughtN75660e {
            jcaughtN75660 := JR.caught(jcaughtN75660e)
            if (JR.instanceOf(jcaughtN75660, "Exception")) {
                l_e := jcaughtN75660
            l_error := "Failed to makePublic"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "makePublic()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75660
            }
        }
    }
}


