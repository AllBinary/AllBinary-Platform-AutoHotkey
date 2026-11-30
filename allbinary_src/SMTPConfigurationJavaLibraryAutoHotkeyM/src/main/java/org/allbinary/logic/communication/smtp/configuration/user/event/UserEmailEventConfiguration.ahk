; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventConfiguration extends JObject {
    static jinterfaces := " UserEmailEventConfigurationInterface "
    f_logUtil := JNull
    f_name := JNull
    f_eventListenerClassPath := JNull

    initFields_UserEmailEventConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UserEmailEventConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventConfiguration()
        this.setName_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        this.setEventListenerClassPath_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3("New", this, " Constructor")
        }
        return this
    }
    jinit_UserEmailEventConfiguration_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventConfiguration()
        this.setName_1(l_hashMap.get_1(UserEmailEventConfigurationData.f_NAME))
        this.setEventListenerClassPath_1(l_hashMap.get_1(UserEmailEventConfigurationData.f_LISTENER_CLASSPATH))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3(("Log: " . JR.str(this.log_0())), this, " Constructor")
        }
        return this
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getEventListenerClassPath_0() {
        return this.f_eventListenerClassPath
    }
    setEventListenerClassPath_1(l_eventListenerClassPath) {
        this.f_eventListenerClassPath := l_eventListenerClassPath
    }
    log_0() {
        return (((("`nUser Email Event Log Info:" . "`nName: ") . this.getName_0()) . "`nEventListenerClassPath: ") . JR.str(this.getEventListenerClassPath_0()))
    }
}


