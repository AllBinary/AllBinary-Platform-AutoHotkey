; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonFireResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonFireResource")
            return
        TouchButtonFireResource.f_instance := TouchButtonFireResource().jinit_TouchButtonFireResource_0()
    }

    initFields_TouchButtonFireResource() {
    }
    static getInstance_0() {
        return TouchButtonFireResource.f_instance
    }
    jinit_TouchButtonFireResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_fire_64_by_64.png", "/touch_button_fire_hint_64_by_64.png")
        this.initFields_TouchButtonFireResource()
        return this
    }
}


