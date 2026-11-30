; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonStrafeLeftResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonStrafeLeftResource")
            return
        TouchButtonStrafeLeftResource.f_instance := TouchButtonStrafeLeftResource().jinit_TouchButtonStrafeLeftResource_0()
    }

    initFields_TouchButtonStrafeLeftResource() {
    }
    static getInstance_0() {
        return TouchButtonStrafeLeftResource.f_instance
    }
    jinit_TouchButtonStrafeLeftResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_strafe_left_arrow_64_by_64.png", "/touch_button_strafe_left_arrow_hint_64_by_64.png")
        this.initFields_TouchButtonStrafeLeftResource()
        return this
    }
}


