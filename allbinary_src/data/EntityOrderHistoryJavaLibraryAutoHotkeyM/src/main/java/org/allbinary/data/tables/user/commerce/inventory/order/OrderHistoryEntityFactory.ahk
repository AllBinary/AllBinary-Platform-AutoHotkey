; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.inventory.order

class OrderHistoryEntityFactory extends JObject {

    initFields_OrderHistoryEntityFactory() {
    }
    jinit_OrderHistoryEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OrderHistoryEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return OrderHistoryEntity().jinit_OrderHistoryEntity_0()
        } catch Any as jcaughtN71857e {
            jcaughtN71857 := JR.caught(jcaughtN71857e)
            if (JR.instanceOf(jcaughtN71857, "Exception")) {
                l_e := jcaughtN71857
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "OrderHistoryEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71857
            }
        }
    }
}


