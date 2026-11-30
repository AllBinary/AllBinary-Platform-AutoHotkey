; Generated Code Do Not Modify
; package org.allbinary.business.context.configuration

class ContextConfigurationTableMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_contextConfigurationInterface := JNull

    initFields_ContextConfigurationTableMapping() {
    }
    jinit_ContextConfigurationTableMapping_1(l_contextConfigurationInterface) {
        this.jinit_JObject_0()
        this.initFields_ContextConfigurationTableMapping()
        this.f_contextConfigurationInterface := l_contextConfigurationInterface
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        return l_hashMap
    }
    getKey_0() {
        return ContextConfigurationData.getInstance_0().f_NAME
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        return l_vector
    }
}


