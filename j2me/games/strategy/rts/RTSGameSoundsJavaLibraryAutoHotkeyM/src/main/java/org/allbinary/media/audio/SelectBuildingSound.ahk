; Generated Code Do Not Modify
; package org.allbinary.media.audio

class SelectBuildingSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "SelectBuildingSound")
            return
        SelectBuildingSound.f_soundInterface := SelectBuildingSound().jinit_SelectBuildingSound_0()
    }

    initFields_SelectBuildingSound() {
    }
    jinit_SelectBuildingSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/select_building.wav")
        this.initFields_SelectBuildingSound()
        return this
    }
    static getInstance_0() {
        return SelectBuildingSound.f_soundInterface
    }
}


