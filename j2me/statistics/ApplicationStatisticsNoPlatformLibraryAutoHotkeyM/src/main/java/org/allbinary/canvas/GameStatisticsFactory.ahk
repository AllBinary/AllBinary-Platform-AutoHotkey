; Generated Code Do Not Modify
; package org.allbinary.canvas

class GameStatisticsFactory extends BaseGameStatistics {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameStatisticsFactory")
            return
        GameStatisticsFactory.f_instance := GameStatisticsFactory().jinit_GameStatisticsFactory_0()
    }

    initFields_GameStatisticsFactory() {
    }

    jinit_GameStatisticsFactory_0() {
        this.jinit_BaseGameStatistics_0()
        this.initFields_GameStatisticsFactory()
        return this
    }
    static getInstance_0() {
        return GameStatisticsFactory.f_instance
    }
    add_1(l_string) {
    }
    toString_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


