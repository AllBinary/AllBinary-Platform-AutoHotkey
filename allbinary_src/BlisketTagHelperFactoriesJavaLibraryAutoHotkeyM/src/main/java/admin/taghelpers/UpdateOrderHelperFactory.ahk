; Generated Code Do Not Modify
; package admin.taghelpers

class UpdateOrderHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_UpdateOrderHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UpdateOrderHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_UpdateOrderHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return UpdateOrderHelper().jinit_UpdateOrderHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68644e {
            jcaughtN68644 := JR.caught(jcaughtN68644e)
            if (JR.instanceOf(jcaughtN68644, "Exception")) {
                l_e := jcaughtN68644
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68644
            }
        }
    }
}


