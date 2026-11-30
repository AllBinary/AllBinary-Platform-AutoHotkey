; Generated Code Do Not Modify
; package views.generic.payment

class PaymentView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull

    initFields_PaymentView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_PaymentView()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_paymentNode := l_document.createElement_1(PaymentData.f_PAYMENT)
            l_document.appendChild_1(l_paymentNode)
            l_paymentVector := PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0().get_1(this.getWeblisketSession_0().getUserName_0())
            l_size := l_paymentVector.size_0()
            l_index := 0
            jforN71812 := true
            while ((jforN71812 ? (jforN71812 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_payment := l_paymentVector.get_1(l_index)
                l_paymentNode.appendChild_1(l_payment.toXmlNode_1(l_document))
            }
            return l_paymentNode
        } catch Any as jcaughtN71591e {
            jcaughtN71591 := JR.caught(jcaughtN71591e)
            if (JR.instanceOf(jcaughtN71591, "Exception")) {
                l_e := jcaughtN71591
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71591
            }
        }
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN72303e {
            jcaughtN72303 := JR.caught(jcaughtN72303e)
            if (JR.instanceOf(jcaughtN72303, "Exception")) {
                l_e := jcaughtN72303
            l_error := "Failed to view Payment"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72303
            }
        }
    }
}


