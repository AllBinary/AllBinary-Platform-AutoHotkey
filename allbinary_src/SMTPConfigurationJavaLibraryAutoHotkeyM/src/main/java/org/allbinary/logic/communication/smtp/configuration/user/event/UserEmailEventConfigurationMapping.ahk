; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventConfigurationMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_userEmailEventConfigurationInterface := JNull

    initFields_UserEmailEventConfigurationMapping() {
    }
    jinit_UserEmailEventConfigurationMapping_1(l_userEmailEventConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventConfigurationMapping()
        this.f_userEmailEventConfigurationInterface := l_userEmailEventConfigurationInterface
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(UserEmailEventConfigurationData.f_NAME, this.f_userEmailEventConfigurationInterface.getName_0())
        l_hashMap.put_2(UserEmailEventConfigurationData.f_LISTENER_CLASSPATH, this.f_userEmailEventConfigurationInterface.getEventListenerClassPath_0())
        return l_hashMap
    }
    getKey_0() {
        return UserEmailEventConfigurationData.f_NAME
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.f_userEmailEventConfigurationInterface.getName_0())
        l_vector.add_1(this.f_userEmailEventConfigurationInterface.getEventListenerClassPath_0())
        return l_vector
    }
}


