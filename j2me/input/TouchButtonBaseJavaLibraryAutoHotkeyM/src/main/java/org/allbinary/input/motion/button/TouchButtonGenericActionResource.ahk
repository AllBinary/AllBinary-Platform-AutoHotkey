; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonGenericActionResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonGenericActionResource")
            return
        TouchButtonGenericActionResource.f_instance := TouchButtonGenericActionResource().jinit_TouchButtonGenericActionResource_0()
    }

    initFields_TouchButtonGenericActionResource() {
    }
    static getInstance_0() {
        return TouchButtonGenericActionResource.f_instance
    }
    jinit_TouchButtonGenericActionResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_generic_action_64_by_64.png", "/touch_button_generic_action_hint_64_by_64.png")
        this.initFields_TouchButtonGenericActionResource()
        return this
    }
}


