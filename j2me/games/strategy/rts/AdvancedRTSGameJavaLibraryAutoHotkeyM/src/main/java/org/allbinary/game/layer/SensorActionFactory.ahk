; Generated Code Do Not Modify
; package org.allbinary.game.layer

class SensorActionFactory extends JObject {
    f_ATTACK := JNull
    f_EVADE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SensorActionFactory")
            return
        SensorActionFactory.f_instance := SensorActionFactory().jinit_SensorActionFactory_0()
    }

    initFields_SensorActionFactory() {
        this.f_ATTACK := SensorAction().jinit_SensorAction_1("Attack")
        this.f_EVADE := SensorAction().jinit_SensorAction_1("Evade")
    }
    static getInstance_0() {
        return SensorActionFactory.f_instance
    }
    jinit_SensorActionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SensorActionFactory()
        return this
    }
}


