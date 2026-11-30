; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonReverseResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonReverseResource")
            return
        TouchButtonReverseResource.f_instance := TouchButtonReverseResource().jinit_TouchButtonReverseResource_0()
    }

    initFields_TouchButtonReverseResource() {
    }
    static getInstance_0() {
        return TouchButtonReverseResource.f_instance
    }
    jinit_TouchButtonReverseResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_reverse_64_by_64.png", "/touch_button_reverse_hint_64_by_64.png")
        this.initFields_TouchButtonReverseResource()
        return this
    }
}


