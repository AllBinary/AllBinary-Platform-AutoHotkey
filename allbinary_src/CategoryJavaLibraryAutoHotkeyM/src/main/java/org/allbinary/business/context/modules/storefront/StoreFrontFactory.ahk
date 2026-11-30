; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront

class StoreFrontFactory extends JObject {

    initFields_StoreFrontFactory() {
    }
    jinit_StoreFrontFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontFactory()
        return this
    }
    static getInstance_1(l_storeName) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_storeFronts := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
            return l_storeFronts.getStoreFrontInterface_1(l_storeName)
        } catch Any as jcaughtN72620e {
            jcaughtN72620 := JR.caught(jcaughtN72620e)
            if (JR.instanceOf(jcaughtN72620, "Exception")) {
                l_e := jcaughtN72620
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "StoreFrontFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN72620
            }
        }
    }
}


