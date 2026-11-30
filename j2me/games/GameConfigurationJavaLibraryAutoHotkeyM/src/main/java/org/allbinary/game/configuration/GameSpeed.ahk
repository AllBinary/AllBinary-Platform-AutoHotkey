; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameSpeed extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameSpeed")
            return
        GameSpeed.f_instance := GameSpeed().jinit_GameSpeed_0()
    }

    initFields_GameSpeed() {
    }

    jinit_GameSpeed_0() {
        this.jinit_JObject_0()
        this.initFields_GameSpeed()
        return this
    }
    getSpeed_0() {
        l_speedGameConfiguration := GameConfigurationCentral.getInstance_0().f_SPEED
        return (JR.i32(JR.i32(l_speedGameConfiguration.getMaxValue_0().intValue_0() - l_speedGameConfiguration.getValue_0().intValue_0()) + 1))
    }
    getDelay_0() {
        l_speedGameConfiguration := GameConfigurationCentral.getInstance_0().f_SPEED
        return JR.i32(19 * (JR.i32(l_speedGameConfiguration.getMaxValue_0().intValue_0() - l_speedGameConfiguration.getValue_0().intValue_0())))
    }
    static getInstance_0() {
        return GameSpeed.f_instance
    }
}


