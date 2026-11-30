; Generated Code Do Not Modify
; package tags.admin.storefront.statistics

class StoreFrontStatisticsTag extends StoreValidationTransformTag {

    initFields_StoreFrontStatisticsTag() {
    }
    jinit_StoreFrontStatisticsTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_StoreFrontStatisticsTag()
        return this
    }
    doStartTag_0() {
        try {
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                    this.setName_1("Validation StoreFrontStatistics View")
                    this.setObjectFile_1("views.admin.storefront.statistics.ValidationStoreFrontStatisticsView")
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN67446e {
            jcaughtN67446 := JR.caught(jcaughtN67446e)
            if (JR.instanceOf(jcaughtN67446, "LicensingException")) {
                l_e := jcaughtN67446
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontStatisticsTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN67446, "Exception")) {
                l_e := jcaughtN67446
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreFrontStatisticsTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67446
            }
        }
    }
}


