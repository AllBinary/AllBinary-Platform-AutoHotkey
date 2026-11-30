; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class DemoGameMidletEvent extends AllBinaryEventObject {
    f_demoGameMidletState := JNull

    initFields_DemoGameMidletEvent() {
    }
    jinit_DemoGameMidletEvent_2(l_anyType, l_demoGameMidletState) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_DemoGameMidletEvent()
        this.f_demoGameMidletState := l_demoGameMidletState
        return this
    }
    init_1(l_anyType) {
        this.setSource_1(l_anyType)
    }
    setDemoGameMidletState_1(l_demoGameMidletState) {
        this.f_demoGameMidletState := l_demoGameMidletState
    }
    getDemoGameMidletState_0() {
        return this.f_demoGameMidletState
    }
}


