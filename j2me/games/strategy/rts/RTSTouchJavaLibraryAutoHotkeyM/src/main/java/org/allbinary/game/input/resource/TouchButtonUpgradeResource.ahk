; Generated Code Do Not Modify
; package org.allbinary.game.input.resource

class TouchButtonUpgradeResource extends TouchButtonResource {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchButtonUpgradeResource")
            return
        TouchButtonUpgradeResource.f_instance := TouchButtonUpgradeResource().jinit_TouchButtonUpgradeResource_0()
    }

    initFields_TouchButtonUpgradeResource() {
    }
    static getInstance_0() {
        return TouchButtonUpgradeResource.f_instance
    }
    jinit_TouchButtonUpgradeResource_0() {
        this.jinit_TouchButtonResource_2("/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")
        this.initFields_TouchButtonUpgradeResource()
        return this
    }
}


