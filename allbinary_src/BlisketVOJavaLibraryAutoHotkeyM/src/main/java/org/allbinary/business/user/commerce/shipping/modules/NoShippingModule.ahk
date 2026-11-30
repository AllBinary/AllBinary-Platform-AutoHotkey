; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class NoShippingModule extends JObject {
    static jinterfaces := " ShippingInterface "
    f_commonStrings := JNull
    f_name := JNull
    f_description := JNull

    initFields_NoShippingModule() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_name := "No Shipping"
        this.f_description := "This shipping method is for items that are not shipped."
    }
    jinit_NoShippingModule_0() {
        this.jinit_JObject_0()
        this.initFields_NoShippingModule()
        return this
    }
    getCost_1(l_order) {
        return Money().jinit_Money_0()
    }
    getDescription_0() {
        return this.f_description
    }
    getName_0() {
        return this.f_name
    }
}


