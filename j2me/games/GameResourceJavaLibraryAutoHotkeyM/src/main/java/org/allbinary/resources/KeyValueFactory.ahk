; Generated Code Do Not Modify
; package org.allbinary.resources

class KeyValueFactory extends JObject {
    f_MAP := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "KeyValueFactory")
            return
        KeyValueFactory.f_instance := KeyValueFactory().jinit_KeyValueFactory_0()
    }

    initFields_KeyValueFactory() {
        this.f_MAP := StdUtil.getInstance_0().createHashtable_0()
    }

    jinit_KeyValueFactory_0() {
        this.jinit_JObject_0()
        this.initFields_KeyValueFactory()
        return this
    }
    static getInstance_0() {
        return KeyValueFactory.f_instance
    }
    get_1(l_key) {
        if ((!this.f_MAP.containsKey_1(l_key))) {
            return l_key
        }
        return this.f_MAP.get_1(l_key)
    }
}


