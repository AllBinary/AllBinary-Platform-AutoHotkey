; Generated Code Do Not Modify
; package taghelpers

class ValidatedViewHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_ValidatedViewHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ValidatedViewHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_ValidatedViewHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return ValidationViewHelper().jinit_ValidationViewHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69087e {
            jcaughtN69087 := JR.caught(jcaughtN69087e)
            if (JR.instanceOf(jcaughtN69087, "Exception")) {
                l_e := jcaughtN69087
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69087
            }
        }
    }
}


