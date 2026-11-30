; Generated Code Do Not Modify
; package admin.taghelpers

class XmlOptionItemsHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_XmlOptionItemsHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_XmlOptionItemsHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_XmlOptionItemsHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return XmlOptionItemsHelper().jinit_XmlOptionItemsHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68552e {
            jcaughtN68552 := JR.caught(jcaughtN68552e)
            if (JR.instanceOf(jcaughtN68552, "Exception")) {
                l_e := jcaughtN68552
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68552
            }
        }
    }
}


