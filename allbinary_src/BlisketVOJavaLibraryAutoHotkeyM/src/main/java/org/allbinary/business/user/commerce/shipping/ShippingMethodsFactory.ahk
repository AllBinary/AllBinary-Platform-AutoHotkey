; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping

class ShippingMethodsFactory extends JObject {
    f_defaultShippingMethodInterface := JNull
    f_document := JNull
    f_shippingVector := JNull
    static f_SHIPPINGMETHODSFILEPATHSTRING := JNull
    static f_SHIPPINGMETHODSFILENAME := "shippingMethods.xml"

    static __New() {
        if (this.Prototype.__Class != "ShippingMethodsFactory")
            return
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_sep := AbPathData.getInstance_0().f_SEPARATOR
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("generic")
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1("shipping")
        l_stringBuffer.append_1(l_sep)
        ShippingMethodsFactory.f_SHIPPINGMETHODSFILEPATHSTRING := l_stringBuffer.toString_0()
    }

    initFields_ShippingMethodsFactory() {
    }
    
    jinit_ShippingMethodsFactory_2(l_abeClientInformation, l_storeFrontInterface) {
        this.jinit_JObject_0()
        this.initFields_ShippingMethodsFactory()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_sep := AbPathData.getInstance_0().f_SEPARATOR
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        l_stringBuffer.append_1(l_storeFrontInterface.getName_0())
        l_stringBuffer.append_1(l_sep)
        l_stringBuffer.append_1(ShippingMethodsFactory.f_SHIPPINGMETHODSFILEPATHSTRING)
        l_abPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), ShippingMethodsFactory.f_SHIPPINGMETHODSFILENAME)
        l_data := CryptFileReader().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(l_abPath)
        this.f_document := DomDocumentHelper.create_1(l_data)
        this.f_shippingVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_nodeList := this.f_document.getElementsByTagName_1(ShippingMethodsData.f_NAME)
        l_index := 0
        jforN72558 := true
        while ((jforN72558 ? (jforN72558 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_node := l_nodeList.item_1(l_index)
            l_shippingMethodNodeChildren := l_node.getChildNodes_0()
            l_shippingMethodNameNode := DomSearchHelper.getNode_2(ShippingMethodData.f_NAME, l_shippingMethodNodeChildren)
            l_classNameNode := DomSearchHelper.getNode_2(DynamicObjectData.f_NAME, l_shippingMethodNameNode.getChildNodes_0())
            l_shippingMethodClassName := DomNodeHelper.getTextNodeValue_1(l_classNameNode)
            l_shippingMethodInterface := AbeFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_shippingMethodClassName)
            this.f_shippingVector.add_1(l_shippingMethodInterface)
            l_defaultShippingMethodNameNode := DomSearchHelper.getNode_2(ShippingMethodData.f_DEFAULT, l_shippingMethodNameNode.getChildNodes_0())
            l_defaultShippingMethodNameNodeValue := DomNodeHelper.getTextNodeValue_1(l_defaultShippingMethodNameNode)
            if (((l_defaultShippingMethodNameNodeValue != JNull) && (l_defaultShippingMethodNameNodeValue.compareTo_1(ShippingMethodData.f_DEFAULT) == 0))) {
                this.f_defaultShippingMethodInterface := l_shippingMethodInterface
            }
        }
        if ((this.f_shippingVector.size_0() < 1)) {
            this.f_defaultShippingMethodInterface := BasicWeightShippingModuleView().jinit_BasicWeightShippingModuleView_0()
            this.f_shippingVector.add_1(this.f_defaultShippingMethodInterface)
            this.f_shippingVector.add_1(NoShippingModuleView().jinit_NoShippingModuleView_0())
        }
        return this
    }
    getInstance_0() {
        return this.f_shippingVector
    }
    getDefaultInstance_0() {
        return this.f_defaultShippingMethodInterface
    }
}


