; Generated Code Do Not Modify
; package org.platform

class ThreedObjResources extends JObject {
    f_hashtable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThreedObjResources")
            return
        ThreedObjResources.f_instance := ThreedObjResources().jinit_ThreedObjResources_0()
    }

    initFields_ThreedObjResources() {
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }

    jinit_ThreedObjResources_0() {
        this.jinit_JObject_0()
        this.initFields_ThreedObjResources()
        return this
    }
    static getInstance_0() {
        return ThreedObjResources.f_instance
    }
    get_1(l_resourceName) {
        l_resourceName2 := this.f_hashtable.get_1(l_resourceName)
        if ((l_resourceName2 != JNull)) {
            return l_resourceName2
        }
        return l_resourceName
    }
}


