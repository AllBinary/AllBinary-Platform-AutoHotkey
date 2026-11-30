; Generated Code Do Not Modify
; package org.allbinary.data.tables.context.module.storefronts

class StoreFrontsEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontsEntityFactory")
            return
        StoreFrontsEntityFactory.f_instance := StoreFrontsEntityFactory().jinit_StoreFrontsEntityFactory_0()
    }

    initFields_StoreFrontsEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return StoreFrontsEntityFactory.f_instance
    }
    jinit_StoreFrontsEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontsEntityFactory()
        return this
    }
    getStoreFrontsEntityInstance_0() {
        try {
            return StoreFrontsEntity().jinit_StoreFrontsEntity_0()
        } catch Any as jcaughtN72251e {
            jcaughtN72251 := JR.caught(jcaughtN72251e)
            if (JR.instanceOf(jcaughtN72251, "Exception")) {
                l_e := jcaughtN72251
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN72251
            }
        }
    }
}


