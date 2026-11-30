; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.configuration

class UserConfigurationDomDocumentMapping extends JObject {
    static jinterfaces := " DomDocumentMappingInterface "
    f_userConfigurationInterface := JNull

    initFields_UserConfigurationDomDocumentMapping() {
    }
    jinit_UserConfigurationDomDocumentMapping_1(l_userConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserConfigurationDomDocumentMapping()
        this.f_userConfigurationInterface := l_userConfigurationInterface
        return this
    }
    toXmlDoc_0() {
        l_document := DomDocumentHelper.create_0()
        l_node := UserConfigurationView().jinit_UserConfigurationView_1(this.f_userConfigurationInterface).toXmlNode_1(l_document)
        l_document.appendChild_1(l_node)
        return l_document
    }
    toDomDocumentString_0() {
        return XmlDocumentHelper.toString_1(this.toXmlDoc_0())
    }
}


