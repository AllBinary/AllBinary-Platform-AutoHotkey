; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonTurnLeftResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonTurnLeftResource")
            return
        TouchButtonTurnLeftResource.f_instance := TouchButtonTurnLeftResource().jinit_TouchButtonTurnLeftResource_0()
    }

    initFields_TouchButtonTurnLeftResource() {
    }
    static getInstance_0() {
        return TouchButtonTurnLeftResource.f_instance
    }
    jinit_TouchButtonTurnLeftResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_turn_left_arrow_64_by_64.png", "/touch_button_turn_left_arrow_hint_64_by_64.png")
        this.initFields_TouchButtonTurnLeftResource()
        return this
    }
}


