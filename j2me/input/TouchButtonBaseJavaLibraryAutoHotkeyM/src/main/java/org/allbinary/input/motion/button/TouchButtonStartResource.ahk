; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonStartResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonStartResource")
            return
        TouchButtonStartResource.f_instance := TouchButtonStartResource().jinit_TouchButtonStartResource_0()
    }

    initFields_TouchButtonStartResource() {
    }
    static getInstance_0() {
        return TouchButtonStartResource.f_instance
    }
    jinit_TouchButtonStartResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_start_64_by_64.png", "/touch_button_start_hint_64_by_64.png")
        this.initFields_TouchButtonStartResource()
        return this
    }
}


