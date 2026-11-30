; Generated Code Do Not Modify
; package admin.taghelpers

class OrderHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_OrderHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_OrderHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return OrderHelper().jinit_OrderHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN69251e {
            jcaughtN69251 := JR.caught(jcaughtN69251e)
            if (JR.instanceOf(jcaughtN69251, "Exception")) {
                l_e := jcaughtN69251
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69251
            }
        }
    }
}


