; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.configuration

class UserConfiguration extends JObject {
    static jinterfaces := " UserConfigurationInterface "
    f_userEmailConfigurationInterface := JNull
    f_timeCreated := JNull
    f_timeLastModified := JNull

    initFields_UserConfiguration() {
    }
    jinit_UserConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_UserConfiguration()
        this.f_userEmailConfigurationInterface := UserEmailConfiguration().jinit_UserEmailConfiguration_0()
        this.f_timeCreated := TimeCreated().jinit_TimeCreated_1(0)
        this.f_timeLastModified := TimeLastModified().jinit_TimeLastModified_1(0)
        return this
    }
    jinit_UserConfiguration_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_UserConfiguration()
        this.f_userEmailConfigurationInterface := UserEmailConfiguration().jinit_UserEmailConfiguration_1(l_hashMap)
        this.f_timeCreated := TimeCreated().jinit_TimeCreated_1(l_hashMap.get_1(EntryData.getInstance_0().f_TIMECREATED))
        this.f_timeLastModified := TimeLastModified().jinit_TimeLastModified_1(l_hashMap.get_1(EntryData.getInstance_0().f_LASTMODIFIED))
        return this
    }
    getUserEmailConfigurationInterface_0() {
        return this.f_userEmailConfigurationInterface
    }
    setUserEmailConfigurationInterface_1(l_userEmailConfigurationInterface) {
        this.f_userEmailConfigurationInterface := l_userEmailConfigurationInterface
    }
    getTimeCreated_0() {
        return this.f_timeCreated
    }
    getTimeLastModified_0() {
        return this.f_timeLastModified
    }
    setTimeCreated_1(l_timeCreated) {
        this.f_timeCreated := l_timeCreated
    }
    setTimeLastModified_1(l_timeLastModified) {
        this.f_timeLastModified := l_timeLastModified
    }
}


