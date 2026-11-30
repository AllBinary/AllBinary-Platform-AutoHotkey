; Generated Code Do Not Modify
; package org.allbinary.game.input.resource

class TouchButtonDowngradeResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonDowngradeResource")
            return
        TouchButtonDowngradeResource.f_instance := TouchButtonDowngradeResource().jinit_TouchButtonDowngradeResource_0()
    }

    initFields_TouchButtonDowngradeResource() {
    }
    static getInstance_0() {
        return TouchButtonDowngradeResource.f_instance
    }
    jinit_TouchButtonDowngradeResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png")
        this.initFields_TouchButtonDowngradeResource()
        return this
    }
}


