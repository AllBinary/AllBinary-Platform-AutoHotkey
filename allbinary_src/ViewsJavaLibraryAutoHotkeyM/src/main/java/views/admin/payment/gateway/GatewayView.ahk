; Generated Code Do Not Modify
; package views.admin.payment.gateway

class GatewayView extends PaymentGatewayViewAbstract {
    f_logUtil := JNull

    initFields_GatewayView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GatewayView_1(l_transformInfoInterface) {
        this.jinit_PaymentGatewayViewAbstract_1(l_transformInfoInterface)
        this.initFields_GatewayView()
        return this
    }
    getFormData_1(l_request) {
        super.getFormData_1(l_request)
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.getPaymentGatewayPrimaryKey_0().getName_0())) {
            this.getPaymentGatewayPrimaryKey_0().setName_1(this.getWeblisketSession_0().getPaymentMethod_0())
        }
    }
    view_0() {
        try {
            l_paymentGatewayInterface := PaymentGatewayEntityFactory.getInstance_0().getPaymentGatewayInterface_2(this.getPaymentGatewayPrimaryKey_0().getStoreName_0(), BasicPaymentTypeUtil.getInstance_0().get_1(this.getPaymentGatewayPrimaryKey_0().getName_0()))
            return PaymentGatewayComponent().jinit_PaymentGatewayComponent_2(this.getTransformInfoInterface_0(), l_paymentGatewayInterface).view_0()
        } catch Any as jcaughtN71468e {
            jcaughtN71468 := JR.caught(jcaughtN71468e)
            if (JR.instanceOf(jcaughtN71468, "Exception")) {
                l_e := jcaughtN71468
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "edit()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71468
            }
        }
    }
}


