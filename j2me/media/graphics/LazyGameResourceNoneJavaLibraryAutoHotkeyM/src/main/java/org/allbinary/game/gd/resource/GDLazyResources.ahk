; Generated Code Do Not Modify
; package org.allbinary.game.gd.resource

class GDLazyResources extends JObject {
    f_imageResourceWidthArray := JNull
    f_imageResourceHeightArray := JNull
    f_requiredResourcesBeforeLoadingArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GDLazyResources")
            return
        GDLazyResources.f_instance := GDLazyResources().jinit_GDLazyResources_0()
    }

    initFields_GDLazyResources() {
        this.f_imageResourceWidthArray := []
        this.f_imageResourceHeightArray := []
        this.f_requiredResourcesBeforeLoadingArray := []
    }

    jinit_GDLazyResources_0() {
        this.jinit_JObject_0()
        this.initFields_GDLazyResources()
        return this
    }
    static getInstance_0() {
        return GDLazyResources.f_instance
    }
}


