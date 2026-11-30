; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonDownResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonDownResource")
            return
        TouchButtonDownResource.f_instance := TouchButtonDownResource().jinit_TouchButtonDownResource_0()
    }

    initFields_TouchButtonDownResource() {
    }
    static getInstance_0() {
        return TouchButtonDownResource.f_instance
    }
    jinit_TouchButtonDownResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_down_arrow_64_by_64.png", "/touch_button_down_arrow_hint_64_by_64.png")
        this.initFields_TouchButtonDownResource()
        return this
    }
}


