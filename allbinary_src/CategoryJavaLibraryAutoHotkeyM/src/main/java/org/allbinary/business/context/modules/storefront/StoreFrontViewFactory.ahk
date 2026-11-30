; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront

class StoreFrontViewFactory extends JObject {
    f_logUtil := JNull

    initFields_StoreFrontViewFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontViewFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontViewFactory()
        return this
    }
    static getInstance_1(l_storeName) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_storeFronts := StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
            return StoreFrontView().jinit_StoreFrontView_1(l_storeFronts.getStoreFrontInterface_1(l_storeName))
        } catch Any as jcaughtN72533e {
            jcaughtN72533 := JR.caught(jcaughtN72533e)
            if (JR.instanceOf(jcaughtN72533, "Exception")) {
                l_e := jcaughtN72533
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "StoreFrontFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN72533
            }
        }
    }
}


