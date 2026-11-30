; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventsConfiguration extends JObject {
    static jinterfaces := " UserEmailEventsConfigurationInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_emailEventHashMap := JNull

    initFields_UserEmailEventsConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_UserEmailEventsConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventsConfiguration()
        this.init_0()
        return this
    }
    jinit_UserEmailEventsConfiguration_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventsConfiguration()
        this.init_0()
        return this
    }
    init_0() {
        this.f_emailEventHashMap := StdUtil.getInstance_0().createHashMap_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, " Constructor")
        }
    }
    getEventConfigurationHashMap_0() {
        return this.f_emailEventHashMap
    }
    addUserEmailEventConfiguration_1(l_userEmailEventConfigurationInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(("Adding: " . l_userEmailEventConfigurationInterface.log_0()), this, "addUserEmailEventConfiguration")
        }
        this.f_emailEventHashMap.put_2(l_userEmailEventConfigurationInterface.getName_0(), l_userEmailEventConfigurationInterface)
    }
    getEventListener_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface) {
        l_userEmailEventConfigurationInterface := this.f_emailEventHashMap.get_1(l_userEmailEventNameData.toString_0())
        return UserEmailEventListenerFactory.getInstance_3(l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface)
    }
}


