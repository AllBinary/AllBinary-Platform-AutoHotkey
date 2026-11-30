; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user

class UserEmailConfigurationView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_userEmailConfigurationInterface := JNull

    initFields_UserEmailConfigurationView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_UserEmailConfigurationView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_UserEmailConfigurationView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.f_userEmailConfigurationInterface := UserEmailConfiguration().jinit_UserEmailConfiguration_0()
        l_childNodeList := l_node.getChildNodes_0()
        l_userEmailEventsConfigurationNode := DomSearchHelper.getNodeNoThrow_2(UserEmailEventsConfigurationData.f_NAME, l_childNodeList)
        l_userEmailEventsConfigurationView := UserEmailEventsConfigurationView().jinit_UserEmailEventsConfigurationView_1(l_userEmailEventsConfigurationNode)
        this.f_userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface_1(l_userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface_0())
        return this
    }
    jinit_UserEmailConfigurationView_1_UserEmailConfigurationInterface(l_userEmailConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserEmailConfigurationView()
        this.f_userEmailConfigurationInterface := l_userEmailConfigurationInterface
        return this
    }
    getEmailConfigurationInterface_0() {
        return this.f_userEmailConfigurationInterface
    }
    toXmlNode_1(l_document) {
        l_emailConfigurationMapping := UserEmailConfigurationMapping().jinit_UserEmailConfigurationMapping_1(this.f_userEmailConfigurationInterface)
        l_hashMap := l_emailConfigurationMapping.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, UserEmailConfigurationData.f_NAME, l_hashMap)
        l_userEmailConfigurationInterface := this.getEmailConfigurationInterface_0()
        l_userEmailEventsConfigurationInterface := l_userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0()
        l_userEmailEventsConfigurationView := UserEmailEventsConfigurationView().jinit_UserEmailEventsConfigurationView_1(l_userEmailEventsConfigurationInterface)
        l_node.appendChild_1(l_userEmailEventsConfigurationView.toXmlNode_1(l_document))
        return l_node
    }
    jinit_UserEmailConfigurationView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_UserEmailConfigurationView_1_Node(a1)
        if (JR.isA(a1, "UserEmailConfigurationInterface"))
            return this.jinit_UserEmailConfigurationView_1_UserEmailConfigurationInterface(a1)
        return this.jinit_UserEmailConfigurationView_1_Node(a1)
    }
}


