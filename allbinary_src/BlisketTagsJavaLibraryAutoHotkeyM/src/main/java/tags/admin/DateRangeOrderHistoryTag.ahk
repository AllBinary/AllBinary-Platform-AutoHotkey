; Generated Code Do Not Modify
; package tags.admin

class DateRangeOrderHistoryTag extends StoreValidationTransformTag {
    f_logUtil := JNull
    f_status := JNull

    initFields_DateRangeOrderHistoryTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DateRangeOrderHistoryTag_0() {
        this.jinit_StoreValidationTransformTag_0()
        this.initFields_DateRangeOrderHistoryTag()
        return this
    }
    setStatus_1(l_value) {
        this.f_status := l_value
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3("Tag Start", this, this.f_tagStrings.f_DO_START_TAG)
            }
            this.setName_1("Range Order History View")
            this.setObjectFile_1("views.admin.orderhistory.DateRangeOrderHistoryView")
            if ((this.getCommand_0() != JNull)) {
                if ((this.getCommand_0().compareTo_1(GLOBALS2.f_VIEW) == 0)) {
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No Such View Command: " . JR.str(this.getCommand_0()))))
                }
                return super.doStartTag_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1("Command Null"))
        } catch Any as jcaughtN69296e {
            jcaughtN69296 := JR.caught(jcaughtN69296e)
            if (JR.instanceOf(jcaughtN69296, "Exception")) {
                l_e := jcaughtN69296
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(DateRangeOrderHistoryTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN69296
            }
        }
    }
}


