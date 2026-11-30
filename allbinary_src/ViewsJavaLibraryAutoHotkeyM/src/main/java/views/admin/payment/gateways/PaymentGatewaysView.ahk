; Generated Code Do Not Modify
; package views.admin.payment.gateways

class PaymentGatewaysView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_paymentGatewayVector := JNull

    initFields_PaymentGatewaysView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentGatewaysView_2(l_transformInfoInterface, l_gatewayVector) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_PaymentGatewaysView()
        this.f_paymentGatewayVector := l_gatewayVector
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_storeName := this.getTransformInfoInterface_0().getStoreName_0()
            l_paymentGatewaysNode := l_document.createElement_1(PaymentGatewaysData.f_NAME)
            l_size := this.f_paymentGatewayVector.size_0()
            l_index := 0
            jforN71324 := true
            while ((jforN71324 ? (jforN71324 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_paymentType := this.f_paymentGatewayVector.get_1(l_index)
                l_hashMap := l_paymentType.toHashMap_0()
                l_hashMap.put_2(EntryData.getInstance_0().f_DEFAULT, PaymentTypeUtil.getInstance_0().getDefault_1(l_storeName).getBasicPaymentType_0().getName_0())
                l_paymentGatewayNode := ModDomHelper.createNodeWithValueNodes_3(l_document, PaymentGatewayData.f_NAME.toString_0(), l_hashMap)
                l_paymentGatewaysNode.appendChild_1(l_paymentGatewayNode)
            }
            return l_paymentGatewaysNode
        } catch Any as jcaughtN71166e {
            jcaughtN71166 := JR.caught(jcaughtN71166e)
            if (JR.instanceOf(jcaughtN71166, "Exception")) {
                l_e := jcaughtN71166
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71166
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
        } catch Any as jcaughtN72030e {
            jcaughtN72030 := JR.caught(jcaughtN72030e)
            if (JR.instanceOf(jcaughtN72030, "Exception")) {
                l_e := jcaughtN72030
            l_error := "Failed to view payment gateways"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN72030
            }
        }
    }
}


