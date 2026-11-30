; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class BasicWeightShippingModuleView extends BasicWeightShippingModule {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull

    initFields_BasicWeightShippingModuleView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicWeightShippingModuleView_0() {
        this.jinit_BasicWeightShippingModule_0()
        this.initFields_BasicWeightShippingModuleView()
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
    validationInfo_0() {
        return JNull
    }
    toXmlNode_1(l_document) {
        try {
            l_shippingMethodNode := l_document.createElement_1(ShippingMethodData.f_NAME)
            l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodData.f_NAME, this.getName_0()))
            l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodData.f_DESCRIPTION, this.getDescription_0()))
            return l_shippingMethodNode
        } catch Any as jcaughtN69602e {
            jcaughtN69602 := JR.caught(jcaughtN69602e)
            if (JR.instanceOf(jcaughtN69602, "Exception")) {
                l_e := jcaughtN69602
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN69602
            }
        }
    }
    toXmlDoc_0() {
        try {
            l_document := DomDocumentHelper.create_0()
            return l_document
        } catch Any as jcaughtN70056e {
            jcaughtN70056 := JR.caught(jcaughtN70056e)
            if (JR.instanceOf(jcaughtN70056, "Exception")) {
                l_e := jcaughtN70056
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlDoc", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70056
            }
        }
    }
    view_0() {
        try {
            return this.f_commonStrings.f_NOT_IMPLEMENTED
        } catch Any as jcaughtN70321e {
            jcaughtN70321 := JR.caught(jcaughtN70321e)
            if (JR.instanceOf(jcaughtN70321, "Exception")) {
                l_e := jcaughtN70321
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70321
            }
        }
    }
}


