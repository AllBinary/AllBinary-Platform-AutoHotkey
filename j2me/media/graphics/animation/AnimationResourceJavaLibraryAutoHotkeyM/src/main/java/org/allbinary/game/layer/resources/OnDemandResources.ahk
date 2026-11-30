; Generated Code Do Not Modify
; package org.allbinary.game.layer.resources

class OnDemandResources extends JObject {
    f_logUtil := JNull
    static f_NULL_ON_DEMAND_RESOURCES := JNull

    static __New() {
        if (this.Prototype.__Class != "OnDemandResources")
            return
        OnDemandResources.f_NULL_ON_DEMAND_RESOURCES := OnDemandResources().jinit_OnDemandResources_0()
    }

    initFields_OnDemandResources() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OnDemandResources_0() {
        this.jinit_JObject_0()
        this.initFields_OnDemandResources()
        return this
    }
    waitFor_0() {
    }
    init_0() {
    }
    initAt_5(l_imageCache, l_resourceAnimationInterfaceFactoryInterfaceFactory, l_portion, l_loadingString, l_index) {
        return 0
    }
}


