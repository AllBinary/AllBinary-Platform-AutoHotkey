; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item

class InventoryEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InventoryEntityFactory")
            return
        InventoryEntityFactory.f_instance := InventoryEntityFactory().jinit_InventoryEntityFactory_0()
    }

    initFields_InventoryEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return InventoryEntityFactory.f_instance
    }
    jinit_InventoryEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InventoryEntityFactory()
        return this
    }
    getInventoryEntityInstance_0() {
        try {
            return InventoryEntity().jinit_InventoryEntity_0()
        } catch Any as jcaughtN71733e {
            jcaughtN71733 := JR.caught(jcaughtN71733e)
            if (JR.instanceOf(jcaughtN71733, "Exception")) {
                l_e := jcaughtN71733
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getInventoryEntityInstance()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71733
            }
        }
    }
}


