; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameConfigurationGauge extends Gauge {

    initFields_GameConfigurationGauge() {
    }
    jinit_GameConfigurationGauge_1(l_gameConfiguration) {
        this.jinit_Gauge_4(l_gameConfiguration.getName_0(), l_gameConfiguration.isModifiable_0().booleanValue_0(), JR.i32(l_gameConfiguration.getMaxValue_0().intValue_0() - l_gameConfiguration.getMinValue_0().intValue_0()), JR.i32(l_gameConfiguration.getValue_0().intValue_0() - l_gameConfiguration.getMinValue_0().intValue_0()))
        this.initFields_GameConfigurationGauge()
        return this
    }
}


