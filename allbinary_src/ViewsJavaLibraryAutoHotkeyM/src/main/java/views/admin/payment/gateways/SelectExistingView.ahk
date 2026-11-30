; Generated Code Do Not Modify
; package views.admin.payment.gateways

class SelectExistingView extends PaymentGatewayViewAbstract {
    f_logUtil := JNull

    initFields_SelectExistingView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_SelectExistingView_1(l_transformInfoInterface) {
        this.jinit_PaymentGatewayViewAbstract_1(l_transformInfoInterface)
        this.initFields_SelectExistingView()
        return this
    }
    view_0() {
        try {
            l_paymentGatewayEntityInterface := PaymentGatewayEntityFactory.getInstance_0()
            l_existingGateways := l_paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(this.getPaymentGatewayPrimaryKey_0().getStoreName_0())
            return PaymentGatewaysView().jinit_PaymentGatewaysView_2(this.getTransformInfoInterface_0(), l_existingGateways).view_0()
        } catch Any as jcaughtN70987e {
            jcaughtN70987 := JR.caught(jcaughtN70987e)
            if (JR.instanceOf(jcaughtN70987, "Exception")) {
                l_e := jcaughtN70987
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70987
            }
        }
    }
}


