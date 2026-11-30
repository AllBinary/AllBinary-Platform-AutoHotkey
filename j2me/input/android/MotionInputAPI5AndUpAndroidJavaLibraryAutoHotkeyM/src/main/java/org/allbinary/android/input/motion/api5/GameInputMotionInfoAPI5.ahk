; Generated Code Do Not Modify
; package org.allbinary.android.input.motion.api5

class GameInputMotionInfoAPI5 extends GameInputMotionInfo {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInputMotionInfoAPI5")
            return
        GameInputMotionInfoAPI5.f_instance := GameInputMotionInfoAPI5().jinit_GameInputMotionInfoAPI5_0()
    }

    initFields_GameInputMotionInfoAPI5() {
    }
    static getInstance_0() {
        return GameInputMotionInfoAPI5.f_instance
    }
    jinit_GameInputMotionInfoAPI5_0() {
        this.jinit_GameInputMotionInfo_2(JInteger.f_MAX_VALUE, 10)
        this.initFields_GameInputMotionInfoAPI5()
        return this
    }
}


