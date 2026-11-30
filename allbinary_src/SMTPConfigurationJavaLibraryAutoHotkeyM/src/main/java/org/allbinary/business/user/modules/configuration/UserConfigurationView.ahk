; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.configuration

class UserConfigurationView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_userConfigurationInterface := JNull

    initFields_UserConfigurationView() {
    }
    jinit_UserConfigurationView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_UserConfigurationView()
        this.f_userConfigurationInterface := UserConfiguration().jinit_UserConfiguration_0()
        l_childNodeList := l_node.getChildNodes_0()
        l_emailConfigurationNode := DomSearchHelper.getNode_2(UserEmailConfigurationData.f_NAME, l_childNodeList)
        l_userEmailConfigurationView := UserEmailConfigurationView().jinit_UserEmailConfigurationView_1(l_emailConfigurationNode)
        l_userEmailConfigurationInterface := l_userEmailConfigurationView.getEmailConfigurationInterface_0()
        this.f_userConfigurationInterface.setUserEmailConfigurationInterface_1(l_userEmailConfigurationInterface)
        l_timeCreatedNode := DomSearchHelper.getNode_2(EntryData.getInstance_0().f_TIMECREATED, l_childNodeList)
        l_timeCreatedView := TimeCreatedView().jinit_TimeCreatedView_1(l_timeCreatedNode)
        this.f_userConfigurationInterface.setTimeCreated_1(l_timeCreatedView.getTimeCreated_0())
        l_timeLastModifiedNode := DomSearchHelper.getNode_2(EntryData.getInstance_0().f_LASTMODIFIED, l_childNodeList)
        l_timeLastModifiedView := TimeLastModifiedView().jinit_TimeLastModifiedView_1(l_timeLastModifiedNode)
        this.f_userConfigurationInterface.setTimeLastModified_1(l_timeLastModifiedView.getTimeLastModified_0())
        return this
    }
    jinit_UserConfigurationView_1_UserConfigurationInterface(l_userConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserConfigurationView()
        this.f_userConfigurationInterface := l_userConfigurationInterface
        return this
    }
    getUserConfigurationInterface_0() {
        return this.f_userConfigurationInterface
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(UserConfigurationData.f_NAME)
        l_userEmailConfigurationView := UserEmailConfigurationView().jinit_UserEmailConfigurationView_1(this.f_userConfigurationInterface.getUserEmailConfigurationInterface_0())
        l_node.appendChild_1(l_userEmailConfigurationView.toXmlNode_1(l_document))
        l_timeCreatedView := TimeCreatedView().jinit_TimeCreatedView_1(this.f_userConfigurationInterface.getTimeCreated_0())
        l_node.appendChild_1(l_timeCreatedView.toXmlNode_1(l_document))
        l_timeLastModifiedView := TimeLastModifiedView().jinit_TimeLastModifiedView_1(this.f_userConfigurationInterface.getTimeLastModified_0())
        l_node.appendChild_1(l_timeLastModifiedView.toXmlNode_1(l_document))
        return l_node
    }
    jinit_UserConfigurationView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_UserConfigurationView_1_Node(a1)
        if (JR.isA(a1, "UserConfigurationInterface"))
            return this.jinit_UserConfigurationView_1_UserConfigurationInterface(a1)
        return this.jinit_UserConfigurationView_1_Node(a1)
    }
}


