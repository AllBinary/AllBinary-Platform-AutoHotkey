; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class PaymentTypeUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_PAYMENTGATEWAYFILEPATHSTRING := JNull
    f_SHIPPINGMETHODSFILENAME := JNull
    f_defaultName := JNull
    f_paymentTypeVector := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PaymentTypeUtil")
            return
        PaymentTypeUtil.f_instance := PaymentTypeUtil().jinit_PaymentTypeUtil_0()
    }

    initFields_PaymentTypeUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_SHIPPINGMETHODSFILENAME := "paymentGatewayTypes.xml"
        this.f_defaultName := JNull
        this.f_paymentTypeVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    
    static getInstance_0() {
        return PaymentTypeUtil.f_instance
    }
    jinit_PaymentTypeUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentTypeUtil()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_sep := AbPathData.getInstance_0().f_SEPARATOR
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("generic")
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("user")
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("commerce")
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("money")
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("payment")
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("gateway")
        l_stringBuffer.append_1(l_sep)
        this.f_PAYMENTGATEWAYFILEPATHSTRING := l_stringBuffer.toString_0()
        return this
    }
    add_1(l_paymentType) {
        this.f_paymentTypeVector.add_1(l_paymentType)
    }
    get_1(l_paymentTypeString) {
        l_size := this.f_paymentTypeVector.size_0()
        l_i := 0
        jforN72954 := true
        while ((jforN72954 ? (jforN72954 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_paymentType := this.f_paymentTypeVector.get_1(l_i)
            if ((l_paymentType.getBasicPaymentType_0().getName_0().compareTo_1(l_paymentTypeString) == 0)) {
                return l_paymentType
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1(("Unknown PaymentType: " . l_paymentTypeString)))
    }
    initDefault_1(l_storeName) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
            this.f_logUtil.putF_3(("initDefault Payment: " . this.f_defaultName), this, "initDefault")
        }
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_defaultName)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
            l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
            l_stringBuffer.append_1(l_storeName)
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
            l_stringBuffer.append_1(this.f_PAYMENTGATEWAYFILEPATHSTRING)
            l_abPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), this.f_SHIPPINGMETHODSFILENAME)
            l_data := CryptFileReader().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(l_abPath)
            l_document := DomDocumentHelper.create_1(l_data)
            l_nodeList := l_document.getElementsByTagName_1(PaymentGatewaysData.f_NAME)
            l_index := 0
            jforN73974 := true
            while ((jforN73974 ? (jforN73974 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_node := l_nodeList.item_1(l_index)
                l_defaultPaymentGatewayNode := DomSearchHelper.getNode_2(EntryData.getInstance_0().f_DEFAULT, l_node.getChildNodes_0())
                l_defaultPaymentGatewayNodeValue := DomNodeHelper.getTextNodeValue_1(l_defaultPaymentGatewayNode)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
                    this.f_logUtil.putF_3(("DefaultPaymentGatewayNodeValue: " . l_defaultPaymentGatewayNodeValue), this, "initDefault")
                }
                if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_defaultPaymentGatewayNodeValue))) {
                    this.f_defaultName := l_defaultPaymentGatewayNodeValue
                }
            }
        }
    }
    getDefault_1(l_storeName) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getDefault")
        }
        this.initDefault_1(l_storeName)
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(this.f_defaultName))) {
            return this.get_1(this.f_defaultName)
        }
        throw JR.throwable(Exception().jinit_Exception_1(("No Default: " . this.f_defaultName)))
    }
    isContain_1(l_paymentType) {
        return this.f_paymentTypeVector.contains_1(l_paymentType)
    }
    difference_1(l_a_PaymentTypeVector) {
        l_diff := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := this.f_paymentTypeVector.size_0()
        l_i := 0
        jforN74995 := true
        while ((jforN74995 ? (jforN74995 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_paymentType := this.f_paymentTypeVector.get_1(l_i)
            if ((!l_a_PaymentTypeVector.contains_1(l_paymentType))) {
                l_diff.add_1(l_paymentType)
            }
        }
        return l_diff
    }
}


