; Generated Code Do Not Modify
; package admin.taghelpers

class CategoryRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_CategoryRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_CategoryRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return CategoryRequestHelper().jinit_CategoryRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68937e {
            jcaughtN68937 := JR.caught(jcaughtN68937e)
            if (JR.instanceOf(jcaughtN68937, "Exception")) {
                l_e := jcaughtN68937
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68937
            }
        }
    }
}


