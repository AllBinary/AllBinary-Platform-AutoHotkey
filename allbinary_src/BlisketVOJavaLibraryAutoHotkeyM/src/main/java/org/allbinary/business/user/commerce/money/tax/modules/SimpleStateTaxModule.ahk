; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.tax.modules

class SimpleStateTaxModule extends JObject {
    static jinterfaces := " TaxModuleInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_streetAddress := JNull
    f_storeFrontInterface := JNull
    f_ALL := JNull
    f_STATETAXPATH := JNull
    f_STATETAXFILE := JNull
    f_document := JNull

    initFields_SimpleStateTaxModule() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_ALL := CommonPhoneStrings.getInstance_0().f_STAR
        this.f_STATETAXPATH := "/generic/taxes/"
        this.f_STATETAXFILE := "stateTaxation.xml"
    }
    jinit_SimpleStateTaxModule_0() {
        this.jinit_JObject_0()
        this.initFields_SimpleStateTaxModule()
        return this
    }
    getTaxRate_2(l_streetAddress, l_storeFrontInterface) {
        this.f_streetAddress := l_streetAddress
        this.f_storeFrontInterface := l_storeFrontInterface
        l_fileAbPath := AbPath().jinit_AbPath_2((((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH) . this.f_storeFrontInterface.getName_0()) . this.f_STATETAXPATH), this.f_STATETAXFILE)
        l_data := CryptFileReader().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(l_fileAbPath)
        this.f_document := DomDocumentHelper.create_1(l_data)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAX)) {
            this.f_logUtil.putF_3(("Tax Doc: " . XmlDocumentHelper.toString_1(this.f_document)), this, "getTaxRate")
        }
        l_state := this.f_streetAddress.getState_0()
        l_country := this.f_streetAddress.getCountry_0()
        l_state := l_state.toUpperCase_0()
        l_nodeList := this.f_document.getElementsByTagName_1(TaxData.f_NAME)
        l_index := 0
        jforN72913 := true
        while ((jforN72913 ? (jforN72913 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_node := l_nodeList.item_1(l_index)
            l_taxNodeChildren := l_node.getChildNodes_0()
            l_streetAddressNode := DomSearchHelper.getNode_2(StreetAddressData.f_NAME, l_taxNodeChildren)
            l_taxableStreetAddress := StreetAddress().jinit_StreetAddress_1(l_streetAddressNode)
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if ((((!l_stringValidationUtil.isEmpty_1(l_country)) && (!l_stringValidationUtil.isEmpty_1(l_taxableStreetAddress.getCountry_0()))) && (l_country.compareTo_1(l_taxableStreetAddress.getCountry_0()) == 0))) {
                if ((((l_state != JNull) && (l_taxableStreetAddress.getState_0() != JNull)) && (l_state.compareTo_1(l_taxableStreetAddress.getState_0()) == 0))) {
                    l_rateNode := DomSearchHelper.getNode_2(TaxData.f_RATE, l_taxNodeChildren)
                    l_taxRate := DomNodeHelper.getTextNodeValue_1(l_rateNode)
                    l_taxRateFloat := JR.f32((Float(JR.f32(l_taxRate).floatValue_0()) * 0.01))
                    return l_taxRateFloat
                }
            }
        }
        return JR.f32(0)
    }
    isValid_2(l_streetAddress, l_storeFrontInterface) {
        try {
            this.f_streetAddress := l_streetAddress
            this.f_storeFrontInterface := l_storeFrontInterface
            l_fileAbPath := AbPath().jinit_AbPath_2((((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH) . this.f_storeFrontInterface.getName_0()) . this.f_STATETAXPATH), this.f_STATETAXFILE)
            l_data := CryptFileReader().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(l_fileAbPath)
            this.f_document := DomDocumentHelper.create_1(l_data)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAX)) {
                this.f_logUtil.putF_3(("Tax Doc: " . XmlDocumentHelper.toString_1(this.f_document)), this, this.f_commonStrings.f_IS_VALID)
            }
            l_country := this.f_streetAddress.getCountry_0()
            l_rootNode := this.f_document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().f_NAME).item_1(0)
            l_nodeList := this.f_document.getElementsByTagName_1(TaxData.f_NAME)
            l_index := 0
            jforN74531 := true
            while ((jforN74531 ? (jforN74531 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_node := l_nodeList.item_1(l_index)
                l_taxNodeChildren := l_node.getChildNodes_0()
                l_streetAddressNode := DomSearchHelper.getNode_2(StreetAddressData.f_NAME, l_taxNodeChildren)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAX)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("StreetAddress Node: ")
                    l_stringBuffer.append_1(l_streetAddressNode.getNodeName_0())
                    l_stringBuffer.append_1(" Value: ")
                    l_stringBuffer.append_1(l_streetAddressNode.getNodeValue_0())
                    l_stringBuffer.append_1(" Number Of Children: ")
                    l_stringBuffer.appendint_1(JR.d2i(l_streetAddressNode.getChildNodes_0().getLength_0()))
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                }
                l_taxableStreetAddress := StreetAddress().jinit_StreetAddress_1(l_streetAddressNode)
                l_stringValidationUtil := StringValidationUtil.getInstance_0()
                if ((((!l_stringValidationUtil.isEmpty_1(l_country)) && (!l_stringValidationUtil.isEmpty_1(l_taxableStreetAddress.getCountry_0()))) && (l_taxableStreetAddress.getCountry_0().compareTo_1(this.f_ALL) == 0))) {
                    return true
                }
                if ((((!l_stringValidationUtil.isEmpty_1(l_country)) && (!l_stringValidationUtil.isEmpty_1(l_taxableStreetAddress.getCountry_0()))) && (l_country.compareTo_1(l_taxableStreetAddress.getCountry_0()) == 0))) {
                    l_state := this.f_streetAddress.getState_0()
                    if ((l_state != JNull)) {
                        return true
                    }
                }
            }
            return false
        } catch Any as jcaughtN73821e {
            jcaughtN73821 := JR.caught(jcaughtN73821e)
            if (JR.instanceOf(jcaughtN73821, "Exception")) {
                l_e := jcaughtN73821
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN73821
            }
        }
    }
}


