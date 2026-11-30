; Generated Code Do Not Modify
; package admin.tags

class CustomLoaderTag extends CustomTagSupport {
    f_logUtil := JNull
    f_command := JNull
    f_webappPath := JNull
    f_propertiesHashMap := JNull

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
            l_anyType := CustomLoaderHelperFactory().jinit_CustomLoaderHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_methodParams := [JR.getClass(this.f_webappPath)]
            l_methodArgs := [this.f_webappPath]
            l_setMethod := l_helperClass.getMethod_2("setWebappPath", l_methodParams)
            l_setMethod.invoke_2(l_anyType, l_methodArgs)
        } catch Any as jcaughtN70964e {
            jcaughtN70964 := JR.caught(jcaughtN70964e)
            if (JR.instanceOf(jcaughtN70964, "LicensingException")) {
                l_e := jcaughtN70964
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70964, "Exception")) {
                l_e := jcaughtN70964
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setCustomLoaderWebappPath()", l_e)
            }
            } else {
                throw jcaughtN70964
            }
        }
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_tagStrings.f_DO_START_TAG)
            }
            if ((this.f_command != JNull)) {
                this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
                if ((this.f_command.compareTo_1(GLOBALS2.f_SET) == 0)) {
                    this.setCustomLoaderWebappPath_0()
                }
            }
            return JR.getStatic(CustomLoaderTag, "f_SKIP_BODY")
        } catch Any as jcaughtN71522e {
            jcaughtN71522 := JR.caught(jcaughtN71522e)
            if (JR.instanceOf(jcaughtN71522, "LicensingException")) {
                l_e := jcaughtN71522
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(CustomLoaderTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN71522, "Exception")) {
                l_e := jcaughtN71522
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(CustomLoaderTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN71522
            }
        }
    }
}


