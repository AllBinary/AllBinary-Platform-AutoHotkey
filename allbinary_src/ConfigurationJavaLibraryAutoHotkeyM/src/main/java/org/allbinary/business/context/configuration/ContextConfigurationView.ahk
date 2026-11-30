; Generated Code Do Not Modify
; package org.allbinary.business.context.configuration

class ContextConfigurationView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_contextConfigurationInterface := JNull

    initFields_ContextConfigurationView() {
    }
    jinit_ContextConfigurationView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_ContextConfigurationView()
        l_childNodeList := l_node.getChildNodes_0()
        this.f_contextConfigurationInterface := ContextConfiguration().jinit_ContextConfiguration_0()
        l_emailConfigurationNode := DomSearchHelper.getNode_2(EmailServerConfigurationData.f_NAME, l_childNodeList)
        l_emailServerConfigurationView := EmailServerConfigurationView().jinit_EmailServerConfigurationView_1(l_emailConfigurationNode)
        this.f_contextConfigurationInterface.setEmailServerConfigurationInterface_1(l_emailServerConfigurationView.getEmailConfigurationInterface_0())
        return this
    }
    jinit_ContextConfigurationView_1_ContextConfigurationInterface(l_contextConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_ContextConfigurationView()
        this.f_contextConfigurationInterface := l_contextConfigurationInterface
        return this
    }
    getContextConfigurationInterface_0() {
        return this.f_contextConfigurationInterface
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(ContextConfigurationData.getInstance_0().f_NAME)
        l_emailServerConfigurationView := EmailServerConfigurationView().jinit_EmailServerConfigurationView_1(this.getContextConfigurationInterface_0().getEmailServerConfigurationInterface_0())
        l_node.appendChild_1(l_emailServerConfigurationView.toXmlNode_1(l_document))
        return l_node
    }
    jinit_ContextConfigurationView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_ContextConfigurationView_1_Node(a1)
        if (JR.isA(a1, "ContextConfigurationInterface"))
            return this.jinit_ContextConfigurationView_1_ContextConfigurationInterface(a1)
        return this.jinit_ContextConfigurationView_1_Node(a1)
    }
}


