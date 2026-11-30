; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.tax

class TaxFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_TAXATIONFILENAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TaxFactory")
            return
        TaxFactory.f_instance := TaxFactory().jinit_TaxFactory_0()
    }

    initFields_TaxFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_TAXATIONFILENAME := "taxationMethod.xml"
    }
    static getInstance_0() {
        return TaxFactory.f_instance
    }
    jinit_TaxFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TaxFactory()
        return this
    }
    getInstance_2(l_abeClientInformation, l_storeFrontInterface) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        l_stringBuffer.append_1(l_storeFrontInterface.getName_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_stringBuffer.append_1("generic")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_stringBuffer.append_1("taxes")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_abPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), this.f_TAXATIONFILENAME)
        l_transformInfoObjectConfigData := TransformInfoObjectConfigData.getInstance_0()
        l_data := CryptFileReader().jinit_CryptFileReader_2(l_transformInfoObjectConfigData.f_UNCRYPTED_EXTENSION, l_transformInfoObjectConfigData.f_ENCRYPTED_EXTENSION).get_1(l_abPath)
        l_document := DomDocumentHelper.create_1(l_data)
        l_taxNameNodeList := l_document.getElementsByTagName_1(TaxData.f_NAME)
        l_index := 0
        jforN73084 := true
        while ((jforN73084 ? (jforN73084 := false, true) : (l_index++, true)) && ((l_index < l_taxNameNodeList.getLength_0()))) {
            l_node := l_taxNameNodeList.item_1(l_index)
            l_nodeList := l_node.getChildNodes_0()
            if ((l_nodeList != JNull)) {
                l_classNameNode := DomSearchHelper.getNode_2(DynamicObjectData.f_NAME, l_nodeList)
                if ((l_classNameNode != JNull)) {
                    l_className := DomNodeHelper.getTextNodeValue_1(l_classNameNode)
                    return AbeFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_className)
                } else {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAX)) {
                        this.f_logUtil.putF_3("Class Node Null", this, this.f_commonStrings.f_GET_INSTANCE)
                    }
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAX)) {
                    this.f_logUtil.putF_3("Tax Name Node Node Children", this, this.f_commonStrings.f_GET_INSTANCE)
                }
            }
        }
        return SimpleStateTaxModule().jinit_SimpleStateTaxModule_0()
    }
}


