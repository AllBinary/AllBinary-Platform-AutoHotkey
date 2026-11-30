; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user

class UserEmailConfiguration extends JObject {
    static jinterfaces := " UserEmailConfigurationInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_userEmailEventsConfigurationInterface := JNull

    initFields_UserEmailConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_UserEmailConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_UserEmailConfiguration()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setUserEmailEventsConfigurationInterface_1(UserEmailEventsConfiguration().jinit_UserEmailEventsConfiguration_0())
        return this
    }
    jinit_UserEmailConfiguration_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_UserEmailConfiguration()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setUserEmailEventsConfigurationInterface_1(UserEmailEventsConfiguration().jinit_UserEmailEventsConfiguration_1(l_hashMap))
        return this
    }
    getUserEmailEventsConfigurationInterface_0() {
        return this.f_userEmailEventsConfigurationInterface
    }
    setUserEmailEventsConfigurationInterface_1(l_userEmailEventsConfigurationInterface) {
        this.f_userEmailEventsConfigurationInterface := l_userEmailEventsConfigurationInterface
    }
}


