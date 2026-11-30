; Generated Code Do Not Modify
; package admin.taghelpers

class OrderItemsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_OrderItemsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderItemsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_OrderItemsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return OrderItemsRequestHelper().jinit_OrderItemsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68480e {
            jcaughtN68480 := JR.caught(jcaughtN68480e)
            if (JR.instanceOf(jcaughtN68480, "Exception")) {
                l_e := jcaughtN68480
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68480
            }
        }
    }
}


