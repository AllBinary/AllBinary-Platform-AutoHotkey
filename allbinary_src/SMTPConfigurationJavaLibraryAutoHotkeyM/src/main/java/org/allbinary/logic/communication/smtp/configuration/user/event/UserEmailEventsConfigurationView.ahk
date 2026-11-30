; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventsConfigurationView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_userEmailEventsConfigurationInterface := JNull

    initFields_UserEmailEventsConfigurationView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_UserEmailEventsConfigurationView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventsConfigurationView()
        this.f_userEmailEventsConfigurationInterface := UserEmailEventsConfiguration().jinit_UserEmailEventsConfiguration_0()
        l_childNodeList := l_node.getChildNodes_0()
        l_emailEventConfigurationNodeVector := DomSearchHelper.getAllNodesNoThrow_2(UserEmailEventConfigurationData.f_NAME, l_childNodeList)
        l_size := l_emailEventConfigurationNodeVector.size_0()
        l_index := 0
        jforN69891 := true
        while ((jforN69891 ? (jforN69891 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_userEmailConfigurationNode := l_emailEventConfigurationNodeVector.get_1(l_index)
            l_userEmailEventConfigurationView := UserEmailEventConfigurationView().jinit_UserEmailEventConfigurationView_1(l_userEmailConfigurationNode)
            this.f_userEmailEventsConfigurationInterface.addUserEmailEventConfiguration_1(l_userEmailEventConfigurationView.getUserEmailEventConfigurationInterface_0())
        }
        return this
    }
    jinit_UserEmailEventsConfigurationView_1_UserEmailEventsConfigurationInterface(l_userEmailEventsConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventsConfigurationView()
        this.f_userEmailEventsConfigurationInterface := l_userEmailEventsConfigurationInterface
        return this
    }
    getUserEmailEventsConfigurationInterface_0() {
        return this.f_userEmailEventsConfigurationInterface
    }
    toXmlNode_1(l_document) {
        l_userEmailConfigurationMapping := UserEmailEventsConfigurationMapping().jinit_UserEmailEventsConfigurationMapping_1(this.f_userEmailEventsConfigurationInterface)
        l_node := l_document.createElement_1(UserEmailEventsConfigurationData.f_NAME)
        l_emailEventHashMap := this.getUserEmailEventsConfigurationInterface_0().getEventConfigurationHashMap_0()
        l_set := l_emailEventHashMap.keySet_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(("Number Of Email Events Specified in file: " . JR.str(l_set.size_0())), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        l_eventNameArray := l_set.toArray_0()
        l_size := l_eventNameArray.Length
        l_index := 0
        jforN70738 := true
        while ((jforN70738 ? (jforN70738 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_eventName := l_eventNameArray[l_index + 1]
            l_userEmailEventsConfigurationInterface := l_emailEventHashMap.get_1(l_eventName)
            l_userEmailEventConfigurationView := UserEmailEventConfigurationView().jinit_UserEmailEventConfigurationView_1(l_userEmailEventsConfigurationInterface)
            l_node.appendChild_1(l_userEmailEventConfigurationView.toXmlNode_1(l_document))
        }
        return l_node
    }
    jinit_UserEmailEventsConfigurationView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_UserEmailEventsConfigurationView_1_Node(a1)
        if (JR.isA(a1, "UserEmailEventsConfigurationInterface"))
            return this.jinit_UserEmailEventsConfigurationView_1_UserEmailEventsConfigurationInterface(a1)
        return this.jinit_UserEmailEventsConfigurationView_1_Node(a1)
    }
}


