; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class NoMovementFactory extends JObject {
    f_movement := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoMovementFactory")
            return
        NoMovementFactory.f_instance := NoMovementFactory().jinit_NoMovementFactory_0()
    }

    initFields_NoMovementFactory() {
        this.f_movement := Movement().jinit_Movement_0()
    }

    jinit_NoMovementFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NoMovementFactory()
        return this
    }
    static getInstance_0() {
        return NoMovementFactory.f_instance
    }
    getMovmentInstance_0() {
        return this.f_movement
    }
}


