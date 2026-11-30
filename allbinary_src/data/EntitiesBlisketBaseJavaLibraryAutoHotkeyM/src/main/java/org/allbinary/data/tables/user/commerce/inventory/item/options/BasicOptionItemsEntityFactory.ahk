; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item.options

class BasicOptionItemsEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicOptionItemsEntityFactory")
            return
        BasicOptionItemsEntityFactory.f_instance := BasicOptionItemsEntityFactory().jinit_BasicOptionItemsEntityFactory_0()
    }

    initFields_BasicOptionItemsEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return BasicOptionItemsEntityFactory.f_instance
    }
    jinit_BasicOptionItemsEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicOptionItemsEntityFactory()
        return this
    }
    getBasicOptionItemsEntityInstance_0() {
        try {
            return BasicOptionItemsEntity().jinit_BasicOptionItemsEntity_0()
        } catch Any as jcaughtN71308e {
            jcaughtN71308 := JR.caught(jcaughtN71308e)
            if (JR.instanceOf(jcaughtN71308, "Exception")) {
                l_e := jcaughtN71308
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71308
            }
        }
    }
}


