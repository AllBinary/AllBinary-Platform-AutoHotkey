; Generated Code Do Not Modify
; package views.admin.payment.gateways

class SelectNewView extends PaymentGatewayViewAbstract {
    f_logUtil := JNull

    initFields_SelectNewView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_SelectNewView_1(l_transformInfoInterface) {
        this.jinit_PaymentGatewayViewAbstract_1(l_transformInfoInterface)
        this.initFields_SelectNewView()
        return this
    }
    view_0() {
        try {
            l_paymentGatewayEntityInterface := PaymentGatewayEntityFactory.getInstance_0()
            l_existingGateways := l_paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(this.getPaymentGatewayPrimaryKey_0().getStoreName_0())
            l_allGatewaysLessExisting := BasicPaymentTypeUtil.getInstance_0().difference_1(l_existingGateways)
            return PaymentGatewaysView().jinit_PaymentGatewaysView_2(this.getTransformInfoInterface_0(), l_allGatewaysLessExisting).view_0()
        } catch Any as jcaughtN71187e {
            jcaughtN71187 := JR.caught(jcaughtN71187e)
            if (JR.instanceOf(jcaughtN71187, "Exception")) {
                l_e := jcaughtN71187
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71187
            }
        }
    }
}


