; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.item.permissions

class PermissionItemsEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PermissionItemsEntityFactory")
            return
        PermissionItemsEntityFactory.f_instance := PermissionItemsEntityFactory().jinit_PermissionItemsEntityFactory_0()
    }

    initFields_PermissionItemsEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return PermissionItemsEntityFactory.f_instance
    }
    jinit_PermissionItemsEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PermissionItemsEntityFactory()
        return this
    }
    static getPermissionItemsEntityInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return PermissionItemsEntity().jinit_PermissionItemsEntity_0()
        } catch Any as jcaughtN71358e {
            jcaughtN71358 := JR.caught(jcaughtN71358e)
            if (JR.instanceOf(jcaughtN71358, "Exception")) {
                l_e := jcaughtN71358
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "PermissionItemsEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71358
            }
        }
    }
}


