; Generated Code Do Not Modify
; package admin.tags

class CustomLoaderTag extends CustomTagSupport {
    f_logUtil := JNull
    f_command := JNull
    f_webappPath := JNull

    initFields_CustomLoaderTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CustomLoaderTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_CustomLoaderTag()
        return this
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    setWebappPath_1(l_value) {
        this.f_webappPath := l_value
    }
    setCustomLoaderWebappPath_0() {
        try {
            l_urlGlobals := AppUrlGlobals().jinit_AppUrlGlobals_0()
            l_urlGlobals.setWebappPath_1(this.f_webappPath)
            URLGLOBALS.init_1(l_urlGlobals)
        } catch Any as jcaughtN69128e {
            jcaughtN69128 := JR.caught(jcaughtN69128e)
            if (JR.instanceOf(jcaughtN69128, "Exception")) {
                l_e := jcaughtN69128
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setCustomLoaderWebappPath()", l_e)
            }
            } else {
                throw jcaughtN69128
            }
        }
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_tagStrings.f_DO_START_TAG)
            }
            if ((this.f_command != JNull)) {
                if ((this.f_command.compareTo_1(GLOBALS2.f_SET) == 0)) {
                    this.setCustomLoaderWebappPath_0()
                }
            }
            return JR.getStatic(CustomLoaderTag, "f_SKIP_BODY")
        } catch Any as jcaughtN69433e {
            jcaughtN69433 := JR.caught(jcaughtN69433e)
            if (JR.instanceOf(jcaughtN69433, "LicensingException")) {
                l_e := jcaughtN69433
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(CustomLoaderTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN69433, "Exception")) {
                l_e := jcaughtN69433
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(CustomLoaderTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN69433
            }
        }
    }
}


