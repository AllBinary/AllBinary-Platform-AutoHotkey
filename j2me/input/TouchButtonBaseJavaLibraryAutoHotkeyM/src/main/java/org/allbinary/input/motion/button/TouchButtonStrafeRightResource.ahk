; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonStrafeRightResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonStrafeRightResource")
            return
        TouchButtonStrafeRightResource.f_instance := TouchButtonStrafeRightResource().jinit_TouchButtonStrafeRightResource_0()
    }

    initFields_TouchButtonStrafeRightResource() {
    }
    static getInstance_0() {
        return TouchButtonStrafeRightResource.f_instance
    }
    jinit_TouchButtonStrafeRightResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_strafe_right_arrow_64_by_64.png", "/touch_button_strafe_right_arrow_hint_64_by_64.png")
        this.initFields_TouchButtonStrafeRightResource()
        return this
    }
}


