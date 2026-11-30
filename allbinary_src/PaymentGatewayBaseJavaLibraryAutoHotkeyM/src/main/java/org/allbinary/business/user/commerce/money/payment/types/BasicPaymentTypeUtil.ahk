; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class BasicPaymentTypeUtil extends JObject {
    f_paymentTypeVector := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicPaymentTypeUtil")
            return
        BasicPaymentTypeUtil.f_instance := BasicPaymentTypeUtil().jinit_BasicPaymentTypeUtil_0()
    }

    initFields_BasicPaymentTypeUtil() {
        this.f_paymentTypeVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    
    static getInstance_0() {
        return BasicPaymentTypeUtil.f_instance
    }
    jinit_BasicPaymentTypeUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicPaymentTypeUtil()
        return this
    }
    add_1(l_paymentType) {
        this.f_paymentTypeVector.add_1(l_paymentType)
    }
    get_1(l_paymentTypeString) {
        l_size := this.f_paymentTypeVector.size_0()
        l_i := 0
        jforN67767 := true
        while ((jforN67767 ? (jforN67767 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_paymentType := this.f_paymentTypeVector.get_1(l_i)
            if ((l_paymentType.getName_0().compareTo_1(l_paymentTypeString) == 0)) {
                return l_paymentType
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1(("Unknown PaymentType: " . l_paymentTypeString)))
    }
    isContain_1(l_paymentType) {
        return this.f_paymentTypeVector.contains_1(l_paymentType)
    }
    difference_1(l_a_PaymentTypeVector) {
        l_diff := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := this.f_paymentTypeVector.size_0()
        l_i := 0
        jforN68237 := true
        while ((jforN68237 ? (jforN68237 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_paymentType := this.f_paymentTypeVector.get_1(l_i)
            if ((!l_a_PaymentTypeVector.contains_1(l_paymentType))) {
                l_diff.add_1(l_paymentType)
            }
        }
        return l_diff
    }
}


