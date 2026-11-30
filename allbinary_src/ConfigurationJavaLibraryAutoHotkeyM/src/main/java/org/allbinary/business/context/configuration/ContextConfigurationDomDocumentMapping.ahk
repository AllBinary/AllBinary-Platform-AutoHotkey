; Generated Code Do Not Modify
; package org.allbinary.business.context.configuration

class ContextConfigurationDomDocumentMapping extends JObject {
    static jinterfaces := " DomDocumentMappingInterface "
    f_contextConfigurationInterface := JNull

    initFields_ContextConfigurationDomDocumentMapping() {
    }
    jinit_ContextConfigurationDomDocumentMapping_1(l_contextConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_ContextConfigurationDomDocumentMapping()
        this.f_contextConfigurationInterface := l_contextConfigurationInterface
        return this
    }
    toXmlDoc_0() {
        l_document := DomDocumentHelper.create_0()
        l_node := ContextConfigurationView().jinit_ContextConfigurationView_1(this.f_contextConfigurationInterface).toXmlNode_1(l_document)
        l_document.appendChild_1(l_node)
        return l_document
    }
    toDomDocumentString_0() {
        return XmlDocumentHelper.toString_1(this.toXmlDoc_0())
    }
}


