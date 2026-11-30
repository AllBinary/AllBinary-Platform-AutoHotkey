; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayPrimaryKey extends JObject {
    static jinterfaces := " Serializable "
    f_storeName := JNull
    f_name := JNull

    initFields_PaymentGatewayPrimaryKey() {
    }
    jinit_PaymentGatewayPrimaryKey_2(l_storeName, l_gatewayName) {
        this.jinit_JObject_0()
        this.initFields_PaymentGatewayPrimaryKey()
        this.setStoreName_1(l_storeName)
        this.setName_1(l_gatewayName)
        return this
    }
    getStoreName_0() {
        return this.f_storeName
    }
    setStoreName_1(l_storeName) {
        this.f_storeName := l_storeName
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(PaymentGatewayPrimaryKey.getName_0())
        l_stringBuffer.append_1(StoreFront.getName_0())
        l_stringBuffer.append_1(" =")
        l_stringBuffer.append_1(this.getStoreName_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(PaymentGateway.getName_0())
        l_stringBuffer.append_1("=")
        l_stringBuffer.append_1(this.getName_0())
        return l_stringBuffer.toString_0()
    }
}


