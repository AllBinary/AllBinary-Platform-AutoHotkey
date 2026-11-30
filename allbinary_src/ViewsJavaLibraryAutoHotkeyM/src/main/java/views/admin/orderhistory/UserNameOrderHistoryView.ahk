; Generated Code Do Not Modify
; package views.admin.orderhistory

class UserNameOrderHistoryView extends HttpStoreComponentView {
    static jinterfaces := " ValidationComponentInterface DomNodeInterface "
    f_logUtil := JNull
    f_request := JNull
    f_userName := JNull
    f_shipped := JNull
    f_partiallyShipped := JNull
    f_processing := JNull
    f_preprocessing := JNull
    f_cancelled := JNull
    f_ON := JNull

    initFields_UserNameOrderHistoryView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_ON := "on"
    }
    jinit_UserNameOrderHistoryView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_UserNameOrderHistoryView()
        this.f_request := this.getPageContext_0().getRequest_0()
        this.f_userName := this.f_request.getParameter_1(UserData.f_USERNAME)
        this.f_preprocessing := this.f_request.getParameter_1(OrderHistoryData.f_PREPROCESSINGNAME)
        this.f_shipped := this.f_request.getParameter_1(OrderHistoryData.f_SHIPPEDNAME)
        this.f_partiallyShipped := this.f_request.getParameter_1(OrderHistoryData.f_PARTIALLYSHIPPEDNAME)
        this.f_processing := this.f_request.getParameter_1(OrderHistoryData.f_PROCESSINGNAME)
        this.f_cancelled := this.f_request.getParameter_1(OrderHistoryData.f_CANCELLEDNAME)
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN76730e {
            jcaughtN76730 := JR.caught(jcaughtN76730e)
            if (JR.instanceOf(jcaughtN76730, "Exception")) {
                l_e := jcaughtN76730
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN76730
            }
        }
    }
    toXmlNode_1(l_document) {
        try {
            l_node := l_document.createElement_1(OrderData.f_ORDERS)
            l_orderHistoryEntity := OrderHistoryEntity().jinit_OrderHistoryEntity_0()
            l_orderReviewVector := l_orderHistoryEntity.getOrders_1(this.f_userName)
            l_size := l_orderReviewVector.size_0()
            l_index := 0
            jforN77187 := true
            while ((jforN77187 ? (jforN77187 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_orderHistory := l_orderReviewVector.get_1(l_index)
                l_orderHistoryNode := l_orderHistory.toXmlNode_1(l_document)
                l_orderNode := l_document.createElement_1(l_orderHistory.getPaymentMethod_0())
                l_node.appendChild_1(l_orderHistory.toXmlNode_1(l_document))
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Attempt to View a users order history", this, "view")
            }
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_PREPROCESSINGNAME, OrderHistoryData.f_PREPROCESSING))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_PROCESSINGNAME, OrderHistoryData.f_PROCESSING))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_CANCELLEDNAME, OrderHistoryData.f_CANCELLED))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_PARTIALLYSHIPPEDNAME, OrderHistoryData.f_PARTIALLYSHIPPED))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, OrderHistoryData.f_SHIPPEDNAME, OrderHistoryData.f_SHIPPED))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, GLOBALS2.f_VIEWNAME, GLOBALS2.f_VIEW))
            return l_node
        } catch Any as jcaughtN76978e {
            jcaughtN76978 := JR.caught(jcaughtN76978e)
            if (JR.instanceOf(jcaughtN76978, "Exception")) {
                l_e := jcaughtN76978
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN76978
            }
        }
    }
    isValid_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3("Started", this, this.f_commonStrings.f_IS_VALID)
        }
        if ((JR.eq(UserName.getInstance_0().isValid_1(this.f_userName), true))) {
            return true
        }
        return false
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        if ((this.f_userName == JNull)) {
            return "No User Name Specified<br />"
        }
        if ((JR.eq(UserName.getInstance_0().isValid_1(this.f_userName), false))) {
            return "Invalid User Name<br />"
        }
        return "Unknown Error<br />"
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


