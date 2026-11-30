; Generated Code Do Not Modify
; package views.generic.order

class OrderView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_request := JNull
    f_order := JNull
    f_orderHistory := JNull
    f_basketReview := JNull

    initFields_OrderView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_OrderView()
        this.f_request := this.getPageContext_0().getRequest_0()
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        l_id := this.f_request.getParameter_1(OrderData.f_ID)
        if ((l_id == JNull)) {
            l_id := this.getWeblisketSession_0().getOrder_0().getId_0()
        }
        this.f_order := Order().jinit_Order_1(Basket().jinit_Basket_0())
        this.f_order.setId_1(l_id)
    }
    toXmlNode_1(l_document) {
        try {
            l_orderHistoryNode := this.f_orderHistory.toXmlNode_1(l_document)
            l_node := l_document.createElement_1(this.f_orderHistory.getPaymentMethod_0())
            l_orderHistoryNode.appendChild_1(this.f_basketReview.toXmlNode_1(l_document))
            l_node.appendChild_1(l_orderHistoryNode)
            return l_node
        } catch Any as jcaughtN72674e {
            jcaughtN72674 := JR.caught(jcaughtN72674e)
            if (JR.instanceOf(jcaughtN72674, "Exception")) {
                l_e := jcaughtN72674
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN72674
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
        } catch Any as jcaughtN73173e {
            jcaughtN73173 := JR.caught(jcaughtN73173e)
            if (JR.instanceOf(jcaughtN73173, "Exception")) {
                l_e := jcaughtN73173
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73173
            }
        }
    }
}


