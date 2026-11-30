; Generated Code Do Not Modify
; package taghelpers

class ViewHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_ViewHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ViewHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_ViewHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return ViewHelper().jinit_ViewHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68957e {
            jcaughtN68957 := JR.caught(jcaughtN68957e)
            if (JR.instanceOf(jcaughtN68957, "Exception")) {
                l_e := jcaughtN68957
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68957
            }
        }
    }
}


