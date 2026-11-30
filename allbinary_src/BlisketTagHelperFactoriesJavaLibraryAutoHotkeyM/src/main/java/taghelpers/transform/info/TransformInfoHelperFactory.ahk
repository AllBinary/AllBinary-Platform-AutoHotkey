; Generated Code Do Not Modify
; package taghelpers.transform.info

class TransformInfoHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_TransformInfoHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_TransformInfoHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return TransformInfoHelper().jinit_TransformInfoHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68577e {
            jcaughtN68577 := JR.caught(jcaughtN68577e)
            if (JR.instanceOf(jcaughtN68577, "Exception")) {
                l_e := jcaughtN68577
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68577
            }
        }
    }
}


