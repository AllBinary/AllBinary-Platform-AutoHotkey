; Generated Code Do Not Modify
; package admin.taghelpers

class CustomLoaderHelper extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_CustomLoaderHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CustomLoaderHelper_2(l_hashMap, l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_CustomLoaderHelper()
        return this
    }
    jinit_CustomLoaderHelper_0() {
        this.jinit_JObject_0()
        this.initFields_CustomLoaderHelper()
        return this
    }
    getWebappPath_0() {
        try {
            return URLGLOBALS.getWebappPath_0()
        } catch Any as jcaughtN68495e {
            jcaughtN68495 := JR.caught(jcaughtN68495e)
            if (JR.instanceOf(jcaughtN68495, "Exception")) {
                l_e := jcaughtN68495
            return JNull
            } else {
                throw jcaughtN68495
            }
        }
    }
    setWebappPath_1(l_path) {
        try {
            l_urlGlobals := AppUrlGlobals().jinit_AppUrlGlobals_0()
            l_urlGlobals.setWebappPath_1(l_path)
            URLGLOBALS.init_1(l_urlGlobals)
        } catch Any as jcaughtN68610e {
            jcaughtN68610 := JR.caught(jcaughtN68610e)
            if (JR.instanceOf(jcaughtN68610, "Exception")) {
                l_e := jcaughtN68610
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setWebappPath()", l_e)
            }
            } else {
                throw jcaughtN68610
            }
        }
    }
}


