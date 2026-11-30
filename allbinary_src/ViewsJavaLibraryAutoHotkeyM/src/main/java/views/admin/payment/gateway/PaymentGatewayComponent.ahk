; Generated Code Do Not Modify
; package views.admin.payment.gateway

class PaymentGatewayComponent extends HttpStoreComponentView {
    f_logUtil := JNull
    f_paymentGatewayInterface := JNull

    initFields_PaymentGatewayComponent() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentGatewayComponent_2(l_transformInfoInterface, l_paymentGatewayInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_PaymentGatewayComponent()
        this.f_paymentGatewayInterface := l_paymentGatewayInterface
        return this
    }
    addDomNodeInterfaces_0() {
        l_paymentType := BasicPaymentTypeUtil.getInstance_0().get_1(this.f_paymentGatewayInterface.getName_0())
        l_paymentGatewayDomNodeFactoryInterface := l_paymentType.getPaymentGatewayDomNodeFactoryInterface_0()
        l_domNodeInterface := l_paymentGatewayDomNodeFactoryInterface.getInstance_1(this.f_paymentGatewayInterface)
        this.addDomNodeInterface_1(l_domNodeInterface)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN70679e {
            jcaughtN70679 := JR.caught(jcaughtN70679e)
            if (JR.instanceOf(jcaughtN70679, "Exception")) {
                l_e := jcaughtN70679
            l_error := "Failed to view payment gateway"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70679
            }
        }
    }
}


