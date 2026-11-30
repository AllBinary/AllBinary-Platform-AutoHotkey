; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventConfigurationView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_userEmailEventConfigurationInterface := JNull

    initFields_UserEmailEventConfigurationView() {
    }
    jinit_UserEmailEventConfigurationView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventConfigurationView()
        l_childNodeList := l_node.getChildNodes_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_name := DomNodeHelper.getTextNodeValue_2(UserEmailEventConfigurationData.f_NAME, l_childNodeList)
        l_hashMap.put_2(UserEmailEventConfigurationData.f_NAME, l_name)
        l_eventListenerClassPath := DomNodeHelper.getTextNodeValue_2(UserEmailEventConfigurationData.f_LISTENER_CLASSPATH, l_childNodeList)
        l_hashMap.put_2(UserEmailEventConfigurationData.f_LISTENER_CLASSPATH, l_eventListenerClassPath)
        this.setUserEmailEventConfigurationInterface_1(UserEmailEventConfiguration().jinit_UserEmailEventConfiguration_1(l_hashMap))
        return this
    }
    jinit_UserEmailEventConfigurationView_1_UserEmailEventConfigurationInterface(l_userEmailEventConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventConfigurationView()
        this.setUserEmailEventConfigurationInterface_1(l_userEmailEventConfigurationInterface)
        return this
    }
    toXmlNode_1(l_document) {
        l_userEmailEventConfigurationMapping := UserEmailEventConfigurationMapping().jinit_UserEmailEventConfigurationMapping_1(this.getUserEmailEventConfigurationInterface_0())
        l_hashMap := l_userEmailEventConfigurationMapping.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, UserEmailEventConfigurationData.f_NAME, l_hashMap)
        return l_node
    }
    getUserEmailEventConfigurationInterface_0() {
        return this.f_userEmailEventConfigurationInterface
    }
    setUserEmailEventConfigurationInterface_1(l_userEmailEventConfigurationInterface) {
        this.f_userEmailEventConfigurationInterface := l_userEmailEventConfigurationInterface
    }
    jinit_UserEmailEventConfigurationView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_UserEmailEventConfigurationView_1_Node(a1)
        if (JR.isA(a1, "UserEmailEventConfigurationInterface"))
            return this.jinit_UserEmailEventConfigurationView_1_UserEmailEventConfigurationInterface(a1)
        return this.jinit_UserEmailEventConfigurationView_1_Node(a1)
    }
}


