; Generated Code Do Not Modify
; package org.allbinary.logic.system.loader

class WebappClassLoaderInfo extends JObject {
    static f_classLoader := JNull

    static __New() {
        if (this.Prototype.__Class != "WebappClassLoaderInfo")
            return
        WebappClassLoaderInfo.f_classLoader := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_WebappClassLoaderInfo() {
    }
    jinit_WebappClassLoaderInfo_0() {
        this.jinit_JObject_0()
        this.initFields_WebappClassLoaderInfo()
        return this
    }
    static setLoader_1(l_classLoader) {
        WebappClassLoaderInfo.f_classLoader := l_classLoader
    }
    static getLoader_0() {
        return WebappClassLoaderInfo.f_classLoader
    }
}


