; Generated Code Do Not Modify
; package views.generic.address.billing

class BillingAddressView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_request := JNull
    f_streetAddress := JNull

    initFields_BillingAddressView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BillingAddressView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_BillingAddressView()
        this.f_request := this.getPageContext_0().getRequest_0()
        return this
    }
    getRequest_0() {
        return this.f_request
    }
    toXmlNode_1(l_document) {
        try {
            l_formNode := l_document.createElement_1(StreetAddressData.f_FORM)
            l_formNode.appendChild_1(this.f_streetAddress.toXmlNode_1(l_document))
            return l_formNode
        } catch Any as jcaughtN70653e {
            jcaughtN70653 := JR.caught(jcaughtN70653e)
            if (JR.instanceOf(jcaughtN70653, "Exception")) {
                l_e := jcaughtN70653
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70653
            }
        }
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
        this.addDomNodeInterface_1(StatesView().jinit_StatesView_0())
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN71119e {
            jcaughtN71119 := JR.caught(jcaughtN71119e)
            if (JR.instanceOf(jcaughtN71119, "Exception")) {
                l_e := jcaughtN71119
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71119
            }
        }
    }
}


