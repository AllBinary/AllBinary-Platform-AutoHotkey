; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.address.billing

class BillingAddressesEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BillingAddressesEntityFactory")
            return
        BillingAddressesEntityFactory.f_instance := BillingAddressesEntityFactory().jinit_BillingAddressesEntityFactory_0()
    }

    initFields_BillingAddressesEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return BillingAddressesEntityFactory.f_instance
    }
    jinit_BillingAddressesEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BillingAddressesEntityFactory()
        return this
    }
    getInstance_1(l_userName) {
        try {
            return BillingAddressesEntity().jinit_BillingAddressesEntity_1(l_userName)
        } catch Any as jcaughtN71463e {
            jcaughtN71463 := JR.caught(jcaughtN71463e)
            if (JR.instanceOf(jcaughtN71463, "Exception")) {
                l_e := jcaughtN71463
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71463
            }
        }
    }
}


