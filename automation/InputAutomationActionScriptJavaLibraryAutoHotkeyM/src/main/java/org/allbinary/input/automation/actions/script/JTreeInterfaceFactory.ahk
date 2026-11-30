; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script

class JTreeInterfaceFactory extends JObject {
    f_jTreeInterface := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "JTreeInterfaceFactory")
            return
        JTreeInterfaceFactory.f_instance := JTreeInterfaceFactory().jinit_JTreeInterfaceFactory_0()
    }

    initFields_JTreeInterfaceFactory() {
    }

    jinit_JTreeInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_JTreeInterfaceFactory()
        return this
    }
    static getInstance_0() {
        return JTreeInterfaceFactory.f_instance
    }
    set_1(l_jTreeInterface) {
        this.f_jTreeInterface := l_jTreeInterface
    }
    getJTreeInterface_0() {
        return this.f_jTreeInterface
    }
}


