; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class NoShippingModuleView extends NoShippingModule {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull

    initFields_NoShippingModuleView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NoShippingModuleView_0() {
        this.jinit_NoShippingModule_0()
        this.initFields_NoShippingModuleView()
        return this
    }
    isValid_0() {
        return JNull
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    toXmlDoc_0() {
        return JNull
    }
    toXmlNode_1(l_document) {
        try {
            l_shippingMethodNode := l_document.createElement_1(ShippingMethodData.f_NAME)
            l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodData.f_NAME, this.getName_0()))
            l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodData.f_DESCRIPTION, this.getDescription_0()))
            return l_shippingMethodNode
        } catch Any as jcaughtN69527e {
            jcaughtN69527 := JR.caught(jcaughtN69527e)
            if (JR.instanceOf(jcaughtN69527, "Exception")) {
                l_e := jcaughtN69527
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN69527
            }
        }
    }
    validationInfo_0() {
        return JNull
    }
    view_0() {
        return JNull
    }
}


