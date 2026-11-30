; Generated Code Do Not Modify
; package admin.taghelpers

class XmlOptionItemsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_XmlOptionItemsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_XmlOptionItemsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_XmlOptionItemsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return XmlOptionItemsRequestHelper().jinit_XmlOptionItemsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68736e {
            jcaughtN68736 := JR.caught(jcaughtN68736e)
            if (JR.instanceOf(jcaughtN68736, "Exception")) {
                l_e := jcaughtN68736
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68736
            }
        }
    }
}


