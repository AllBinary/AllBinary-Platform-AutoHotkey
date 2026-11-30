; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonBlankResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonBlankResource")
            return
        TouchButtonBlankResource.f_instance := TouchButtonBlankResource().jinit_TouchButtonBlankResource_0()
    }

    initFields_TouchButtonBlankResource() {
    }
    static getInstance_0() {
        return TouchButtonBlankResource.f_instance
    }
    jinit_TouchButtonBlankResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_64_by_64.png", "/touch_button_hint_64_by_64.png")
        this.initFields_TouchButtonBlankResource()
        return this
    }
}


