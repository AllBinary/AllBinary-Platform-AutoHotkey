; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventsConfigurationMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_userEmailEventsConfigurationInterface := JNull

    initFields_UserEmailEventsConfigurationMapping() {
    }
    jinit_UserEmailEventsConfigurationMapping_1(l_userEmailEventsConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventsConfigurationMapping()
        this.f_userEmailEventsConfigurationInterface := l_userEmailEventsConfigurationInterface
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        return l_hashMap
    }
    getKey_0() {
        return UserEmailEventsConfigurationData.f_NAME
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        return l_vector
    }
}


