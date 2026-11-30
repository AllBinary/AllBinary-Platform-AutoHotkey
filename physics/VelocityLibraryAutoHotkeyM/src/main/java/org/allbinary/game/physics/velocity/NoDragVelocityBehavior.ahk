; Generated Code Do Not Modify
; package org.allbinary.game.physics.velocity

class NoDragVelocityBehavior extends VelocityBehaviorBase {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoDragVelocityBehavior")
            return
        NoDragVelocityBehavior.f_instance := NoDragVelocityBehavior().jinit_NoDragVelocityBehavior_0()
    }

    initFields_NoDragVelocityBehavior() {
    }

    jinit_NoDragVelocityBehavior_0() {
        this.jinit_VelocityBehaviorBase_0()
        this.initFields_NoDragVelocityBehavior()
        return this
    }
}


