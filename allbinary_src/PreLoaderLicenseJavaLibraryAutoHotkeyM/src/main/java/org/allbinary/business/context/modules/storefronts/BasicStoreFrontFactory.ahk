; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefronts

class BasicStoreFrontFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicStoreFrontFactory")
            return
        BasicStoreFrontFactory.f_instance := BasicStoreFrontFactory().jinit_BasicStoreFrontFactory_0()
    }

    initFields_BasicStoreFrontFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return BasicStoreFrontFactory.f_instance
    }
    jinit_BasicStoreFrontFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicStoreFrontFactory()
        return this
    }
    getInstance_1(l_storeName) {
        try {
            l_storeFronts := BasicStoreFrontsEntity().jinit_BasicStoreFrontsEntity_0()
            return l_storeFronts.getStoreFrontInterface_1(l_storeName)
        } catch Any as jcaughtN70845e {
            jcaughtN70845 := JR.caught(jcaughtN70845e)
            if (JR.instanceOf(jcaughtN70845, "Exception")) {
                l_e := jcaughtN70845
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN70845
            }
        }
    }
}


