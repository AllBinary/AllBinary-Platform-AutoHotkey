; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class BasicWeightShippingModule extends JObject {
    static jinterfaces := " ShippingInterface "
    f_commonStrings := JNull
    f_name := JNull
    f_description := JNull

    initFields_BasicWeightShippingModule() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_name := "Basic Shipping (5 to 7 working days)"
        this.f_description := "We will soon provide a variety of shipping methods."
    }
    jinit_BasicWeightShippingModule_0() {
        this.jinit_JObject_0()
        this.initFields_BasicWeightShippingModule()
        return this
    }
    getCost_1(l_order) {
        l_basket := l_order.getBasket_0()
        l_money := Money().jinit_Money_0()
        l_money.add_1(l_basket.getTotalWeight_0())
        l_money.multiply_1(1)
        l_money.add_1("3.50")
        return l_money
    }
    getDescription_0() {
        return this.f_description
    }
    getName_0() {
        return this.f_name
    }
}


