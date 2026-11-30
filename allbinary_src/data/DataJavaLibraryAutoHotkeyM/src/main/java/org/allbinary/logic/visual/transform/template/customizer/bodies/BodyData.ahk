; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.bodies

class BodyData extends JObject {
    f_NAME := JNull
    f_VIEWNAMEKEY := JNull
    f_MIN := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BodyData")
            return
        BodyData.f_instance := BodyData().jinit_BodyData_0()
    }

    initFields_BodyData() {
        this.f_NAME := "BODY_NAME"
        this.f_VIEWNAMEKEY := "Body"
        this.f_MIN := 0
    }
    jinit_BodyData_0() {
        this.jinit_JObject_0()
        this.initFields_BodyData()
        return this
    }
    static getInstance_0() {
        return BodyData.f_instance
    }
}


