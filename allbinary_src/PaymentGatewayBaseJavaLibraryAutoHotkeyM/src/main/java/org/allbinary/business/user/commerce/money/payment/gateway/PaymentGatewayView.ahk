; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_paymentGatewayInterface := JNull

    initFields_PaymentGatewayView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_PaymentGatewayView_1(l_paymentGatewayInterface) {
        this.jinit_JObject_0()
        this.initFields_PaymentGatewayView()
        this.f_paymentGatewayInterface := l_paymentGatewayInterface
        return this
    }
    getPaymentGatewayInterface_0() {
        return this.f_paymentGatewayInterface
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "toXmlNode")
            }
            l_hashMap := PaymentGatewayMapping().jinit_PaymentGatewayMapping_1(this.f_paymentGatewayInterface).toHashMap_0()
            l_hashMap.putAll_1(this.toHashMap_0())
            l_paymentGatewayNode := ModDomHelper.createNodeWithValueNodes_3(l_document, PaymentGatewayData.f_NAME.toString_0(), l_hashMap)
            return l_paymentGatewayNode
        } catch Any as jcaughtN70871e {
            jcaughtN70871 := JR.caught(jcaughtN70871e)
            if (JR.instanceOf(jcaughtN70871, "Exception")) {
                l_e := jcaughtN70871
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70871
            }
        }
    }
}


