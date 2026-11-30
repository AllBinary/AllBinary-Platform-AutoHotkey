; Generated Code Do Not Modify
; package org.allbinary.logic.system

class PlatformAssetManager extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PlatformAssetManager")
            return
        PlatformAssetManager.f_instance := PlatformAssetManager().jinit_PlatformAssetManager_0()
    }

    initFields_PlatformAssetManager() {
    }

    jinit_PlatformAssetManager_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformAssetManager()
        return this
    }
    static getInstance_0() {
        return PlatformAssetManager.f_instance
    }
    getResourceAsStream_1(l_resource) {
        l_resourceUtil := ResourceUtil.getInstance_0()
        l_inputStream := l_resourceUtil.getResourceAsStream_1(l_resource)
        return l_inputStream
    }
}


