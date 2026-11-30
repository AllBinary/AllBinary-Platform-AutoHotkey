; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.configuration.user

class UserEmailConfigurationMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_userEmailConfigurationInterface := JNull

    initFields_UserEmailConfigurationMapping() {
    }
    jinit_UserEmailConfigurationMapping_1(l_userEmailConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_UserEmailConfigurationMapping()
        this.f_userEmailConfigurationInterface := l_userEmailConfigurationInterface
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        return l_hashMap
    }
    getKey_0() {
        return UserEmailConfigurationData.f_NAME
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        return l_vector
    }
}


