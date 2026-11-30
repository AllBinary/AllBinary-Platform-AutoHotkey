; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.order

class OrderItemsEntityFactory extends JObject {

    initFields_OrderItemsEntityFactory() {
    }
    jinit_OrderItemsEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OrderItemsEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return OrderItemsEntity().jinit_OrderItemsEntity_0()
        } catch Any as jcaughtN71278e {
            jcaughtN71278 := JR.caught(jcaughtN71278e)
            if (JR.instanceOf(jcaughtN71278, "Exception")) {
                l_e := jcaughtN71278
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "OrderItemsEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71278
            }
        }
    }
}


