; Generated Code Do Not Modify
; package views.admin.payment.gateway

class PaymentGatewayViewAbstract extends TransformInfoHttpComposite {
    f_paymentGatewayPrimaryKey := JNull

    initFields_PaymentGatewayViewAbstract() {
    }
    jinit_PaymentGatewayViewAbstract_1(l_transformInfoInterface) {
        this.jinit_TransformInfoHttpComposite_1(l_transformInfoInterface)
        this.initFields_PaymentGatewayViewAbstract()
        this.getFormData_1(this.getPageContext_0().getRequest_0())
        return this
    }
    getFormData_1(l_request) {
        l_storeName := this.getWeblisketSession_0().getStoreName_0()
        l_gatewayName := l_request.getParameter_1(PaymentGatewayData.f_NAME.toString_0())
        this.setPaymentGatewayPrimaryKey_1(PaymentGatewayPrimaryKey().jinit_PaymentGatewayPrimaryKey_2(l_storeName, l_gatewayName))
    }
    getPaymentGatewayPrimaryKey_0() {
        return this.f_paymentGatewayPrimaryKey
    }
    setPaymentGatewayPrimaryKey_1(l_paymentGatewayPrimaryKey) {
        this.f_paymentGatewayPrimaryKey := l_paymentGatewayPrimaryKey
    }
}


