; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonTurnRightResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonTurnRightResource")
            return
        TouchButtonTurnRightResource.f_instance := TouchButtonTurnRightResource().jinit_TouchButtonTurnRightResource_0()
    }

    initFields_TouchButtonTurnRightResource() {
    }
    static getInstance_0() {
        return TouchButtonTurnRightResource.f_instance
    }
    jinit_TouchButtonTurnRightResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_turn_right_arrow_64_by_64.png", "/touch_button_turn_right_arrow_hint_64_by_64.png")
        this.initFields_TouchButtonTurnRightResource()
        return this
    }
}


