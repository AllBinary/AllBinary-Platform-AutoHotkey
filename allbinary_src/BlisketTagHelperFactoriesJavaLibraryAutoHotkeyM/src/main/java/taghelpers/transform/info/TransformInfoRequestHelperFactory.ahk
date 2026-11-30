; Generated Code Do Not Modify
; package taghelpers.transform.info

class TransformInfoRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_TransformInfoRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_TransformInfoRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return TransformInfoRequestHelper().jinit_TransformInfoRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68759e {
            jcaughtN68759 := JR.caught(jcaughtN68759e)
            if (JR.instanceOf(jcaughtN68759, "Exception")) {
                l_e := jcaughtN68759
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68759
            }
        }
    }
}


