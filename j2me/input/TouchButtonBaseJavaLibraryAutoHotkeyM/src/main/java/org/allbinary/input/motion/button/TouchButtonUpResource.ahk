; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonUpResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonUpResource")
            return
        TouchButtonUpResource.f_instance := TouchButtonUpResource().jinit_TouchButtonUpResource_0()
    }

    initFields_TouchButtonUpResource() {
    }
    static getInstance_0() {
        return TouchButtonUpResource.f_instance
    }
    jinit_TouchButtonUpResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_up_arrow_64_by_64.png", "/touch_button_up_arrow_hint_64_by_64.png")
        this.initFields_TouchButtonUpResource()
        return this
    }
}


