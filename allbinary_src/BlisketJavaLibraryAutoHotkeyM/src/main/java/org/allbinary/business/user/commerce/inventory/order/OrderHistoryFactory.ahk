; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.order

class OrderHistoryFactory extends JObject {
    f_logUtil := JNull

    initFields_OrderHistoryFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHistoryFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OrderHistoryFactory()
        return this
    }
    static getInstance_1(l_id) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_orderHistoryEntityInterface := OrderHistoryEntity().jinit_OrderHistoryEntity_0()
            return l_orderHistoryEntityInterface.getOrder_1(l_id)
        } catch Any as jcaughtN73004e {
            jcaughtN73004 := JR.caught(jcaughtN73004e)
            if (JR.instanceOf(jcaughtN73004, "Exception")) {
                l_e := jcaughtN73004
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "OrderHistoryFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN73004
            }
        }
    }
}


