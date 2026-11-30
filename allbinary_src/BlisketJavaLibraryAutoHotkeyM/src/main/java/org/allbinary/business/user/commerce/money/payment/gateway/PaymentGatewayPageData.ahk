; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayPageData extends JObject {
    f_MAKEPAYMENT := JNull
    f_CHECKOUT := JNull
    f_SHIPPING := JNull
    f_SHIPPINGADDRESS := JNull
    f_SHIPPINGADDRESSACTION := JNull
    f_BILLINGADDRESS := JNull
    f_PAYMENT := JNull
    f_AUTHORIZE := JNull
    f_FINISH := JNull
    static f_EXTENSION := ".jsp"
    static f_NAME := JNull
    static f_FORWARDMAKEPAYMENT := "MakePayment.jsp"
    static f_PAYMENTOPTIONS := JNull
    static f_STARTCHECKOUT := JNull

    static __New() {
        if (this.Prototype.__Class != "PaymentGatewayPageData")
            return
        PaymentGatewayPageData.f_NAME := StringUtil.getInstance_0().f_EMPTY_STRING
        PaymentGatewayPageData.f_PAYMENTOPTIONS := ("PaymentOptions" . PaymentGatewayPageData.f_EXTENSION)
        PaymentGatewayPageData.f_STARTCHECKOUT := ("StartCheckout" . PaymentGatewayPageData.f_EXTENSION)
    }

    initFields_PaymentGatewayPageData() {
    }
    jinit_PaymentGatewayPageData_2(l_location, l_paymentMethod) {
        this.jinit_JObject_0()
        this.initFields_PaymentGatewayPageData()
        l_paymentMethodString := (PaymentGatewayPageData.f_NAME . l_paymentMethod)
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_location)
        l_stringBuffer.append_1("MakePayment")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_MAKEPAYMENT := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("Checkout")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_CHECKOUT := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("Shipping")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_SHIPPING := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("ShippingAddress")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_SHIPPINGADDRESS := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("ShippingAddressAction")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_SHIPPINGADDRESSACTION := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("BillingAddress")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_BILLINGADDRESS := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("Payment")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_PAYMENT := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("Authorize")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_AUTHORIZE := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_paymentMethodString)
        l_stringBuffer.append_1("PaymentFinish")
        l_stringBuffer.append_1(PaymentGatewayPageData.f_EXTENSION)
        this.f_FINISH := l_stringBuffer.toString_0()
        return this
    }
}


