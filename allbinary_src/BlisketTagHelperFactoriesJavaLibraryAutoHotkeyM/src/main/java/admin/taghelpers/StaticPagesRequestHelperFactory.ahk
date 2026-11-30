; Generated Code Do Not Modify
; package admin.taghelpers

class StaticPagesRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_StaticPagesRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StaticPagesRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_StaticPagesRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return StaticPagesRequestHelper().jinit_StaticPagesRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68840e {
            jcaughtN68840 := JR.caught(jcaughtN68840e)
            if (JR.instanceOf(jcaughtN68840, "Exception")) {
                l_e := jcaughtN68840
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68840
            }
        }
    }
}


