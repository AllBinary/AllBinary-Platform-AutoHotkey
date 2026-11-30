; Generated Code Do Not Modify
; package views.generic.address.shipping

class ShippingAddressView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_request := JNull
    f_streetAddress := JNull

    initFields_ShippingAddressView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ShippingAddressView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_ShippingAddressView()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        this.f_request := l_httpTransformInfoInterface.getPageContext_0().getRequest_0()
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
        } catch Any as jcaughtN70748e {
            jcaughtN70748 := JR.caught(jcaughtN70748e)
            if (JR.instanceOf(jcaughtN70748, "Exception")) {
                l_e := jcaughtN70748
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70748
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
        } catch Any as jcaughtN71214e {
            jcaughtN71214 := JR.caught(jcaughtN71214e)
            if (JR.instanceOf(jcaughtN71214, "Exception")) {
                l_e := jcaughtN71214
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71214
            }
        }
    }
}


