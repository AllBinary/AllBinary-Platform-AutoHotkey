; Generated Code Do Not Modify
; package org.allbinary.android.input.motion.api1

class GameInputMotionInfoAPI1 extends GameInputMotionInfo {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInputMotionInfoAPI1")
            return
        GameInputMotionInfoAPI1.f_instance := GameInputMotionInfoAPI1().jinit_GameInputMotionInfoAPI1_0()
    }

    initFields_GameInputMotionInfoAPI1() {
    }
    static getInstance_0() {
        return GameInputMotionInfoAPI1.f_instance
    }
    jinit_GameInputMotionInfoAPI1_0() {
        this.jinit_GameInputMotionInfo_2(4, 1)
        this.initFields_GameInputMotionInfoAPI1()
        return this
    }
}


