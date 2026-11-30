; Generated Code Do Not Modify
; package views.generic.address.billing

class BillingAddressesView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_request := JNull
    f_streetAddresses := JNull

    initFields_BillingAddressesView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BillingAddressesView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_BillingAddressesView()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        this.f_request := l_httpTransformInfoInterface.getPageContext_0().getRequest_0()
        return this
    }
    getRequest_0() {
        return this.f_request
    }
    toXmlNode_1(l_document) {
        try {
            l_billingAddressesNode := l_document.createElement_1(BillingAddressData.f_MULTIPLE)
            l_size := this.f_streetAddresses.size_0()
            l_index := 0
            jforN71378 := true
            while ((jforN71378 ? (jforN71378 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_streetAddress := this.f_streetAddresses.get_1(l_index)
                l_billingAddressesNode.appendChild_1(l_streetAddress.toXmlNode_1(l_document))
            }
            l_billingAddressesNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, StreetAddressData.f_NUMBEROFADDRESSES, this.f_streetAddresses.size_0().toString_0()))
            return l_billingAddressesNode
        } catch Any as jcaughtN71266e {
            jcaughtN71266 := JR.caught(jcaughtN71266e)
            if (JR.instanceOf(jcaughtN71266, "Exception")) {
                l_e := jcaughtN71266
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71266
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
        } catch Any as jcaughtN71965e {
            jcaughtN71965 := JR.caught(jcaughtN71965e)
            if (JR.instanceOf(jcaughtN71965, "Exception")) {
                l_e := jcaughtN71965
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71965
            }
        }
    }
}


