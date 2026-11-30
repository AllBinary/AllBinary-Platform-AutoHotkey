; Generated Code Do Not Modify
; package org.allbinary.game.configuration.event

class GameFeatureEvent extends AllBinaryEventObject {
    f_whatChanged := JNull

    initFields_GameFeatureEvent() {
    }
    jinit_GameFeatureEvent_2(l_anyType, l_whatChanged) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_GameFeatureEvent()
        this.f_whatChanged := l_whatChanged
        return this
    }
    getWhatChanged_0() {
        return this.f_whatChanged
    }
    getGameOption_0() {
        return this.getSource_0()
    }
}


