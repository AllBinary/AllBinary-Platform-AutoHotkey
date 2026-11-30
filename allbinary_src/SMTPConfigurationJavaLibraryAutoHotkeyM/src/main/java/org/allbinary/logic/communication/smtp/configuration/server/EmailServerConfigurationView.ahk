; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.server

class EmailServerConfigurationView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_emailServerConfigurationInterface := JNull

    initFields_EmailServerConfigurationView() {
    }
    jinit_EmailServerConfigurationView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_EmailServerConfigurationView()
        l_childNodeList := l_node.getChildNodes_0()
        l_server := DomNodeHelper.getTextNodeValue_2(EmailServerConfigurationData.f_SERVER, l_childNodeList)
        l_accountName := DomNodeHelper.getTextNodeValue_2(EmailServerConfigurationData.f_ACCOUNT, l_childNodeList)
        l_password := DomNodeHelper.getTextNodeValue_2(EmailServerConfigurationData.f_PASSWORD, l_childNodeList)
        this.f_emailServerConfigurationInterface := EmailServerConfiguration().jinit_EmailServerConfiguration_3(l_accountName, l_password, l_server)
        return this
    }
    jinit_EmailServerConfigurationView_1_EmailServerConfigurationInterface(l_emailServerConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_EmailServerConfigurationView()
        this.f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
        return this
    }
    getEmailConfigurationInterface_0() {
        return this.f_emailServerConfigurationInterface
    }
    toXmlNode_1(l_document) {
        l_emailConfigurationMapping := EmailServerConfigurationMapping().jinit_EmailServerConfigurationMapping_1(this.f_emailServerConfigurationInterface)
        l_hashMap := l_emailConfigurationMapping.toHashMap_0()
        l_node := ModDomHelper.createNodeWithValueNodes_3(l_document, EmailServerConfigurationData.f_NAME, l_hashMap)
        return l_node
    }
    jinit_EmailServerConfigurationView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_EmailServerConfigurationView_1_Node(a1)
        if (JR.isA(a1, "EmailServerConfigurationInterface"))
            return this.jinit_EmailServerConfigurationView_1_EmailServerConfigurationInterface(a1)
        return this.jinit_EmailServerConfigurationView_1_Node(a1)
    }
}


