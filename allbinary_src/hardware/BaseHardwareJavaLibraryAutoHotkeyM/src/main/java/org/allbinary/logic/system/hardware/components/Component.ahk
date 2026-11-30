; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components

class Component extends JObject {
    f_name := JNull

    initFields_Component() {
    }
    jinit_Component_1(l_componentName) {
        this.jinit_JObject_0()
        this.initFields_Component()
        this.f_name := l_componentName
        return this
    }
    toString_0() {
        return this.f_name
    }
}


