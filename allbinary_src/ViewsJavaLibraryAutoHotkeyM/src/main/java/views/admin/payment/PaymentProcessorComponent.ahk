; Generated Code Do Not Modify
; package views.admin.payment

class PaymentProcessorComponent extends HttpStoreComponentView {
    f_logUtil := JNull

    initFields_PaymentProcessorComponent() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentProcessorComponent_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_PaymentProcessorComponent()
        return this
    }
    addDomNodeInterfaces_0() {
        l_paymentProcessorInterface := PaymentProcessorInterfaceFactory.getInstance_0().getInstance_1(this.getTransformInfoInterface_0())
        l_paymentProcessorInterface.process_0()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        l_httpTransformInfoInterface.getWeblisketSession_0().removeBasket_0()
        this.addDomNodeInterface_1(l_paymentProcessorInterface)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN69980e {
            jcaughtN69980 := JR.caught(jcaughtN69980e)
            if (JR.instanceOf(jcaughtN69980, "Exception")) {
                l_e := jcaughtN69980
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69980
            }
        }
    }
}


