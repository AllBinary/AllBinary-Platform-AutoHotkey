; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.address.shipping

class ShippingAddressesEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ShippingAddressesEntityFactory")
            return
        ShippingAddressesEntityFactory.f_instance := ShippingAddressesEntityFactory().jinit_ShippingAddressesEntityFactory_0()
    }

    initFields_ShippingAddressesEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return ShippingAddressesEntityFactory.f_instance
    }
    jinit_ShippingAddressesEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ShippingAddressesEntityFactory()
        return this
    }
    getInstance_1(l_userName) {
        try {
            return ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(l_userName)
        } catch Any as jcaughtN71463e {
            jcaughtN71463 := JR.caught(jcaughtN71463e)
            if (JR.instanceOf(jcaughtN71463, "Exception")) {
                l_e := jcaughtN71463
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getShippingAddressesEntityInstance()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71463
            }
        }
    }
}


