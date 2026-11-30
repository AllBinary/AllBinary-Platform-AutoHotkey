; Generated Code Do Not Modify
; package org.allbinary.media.audio

class BuildingSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "BuildingSound")
            return
        BuildingSound.f_soundInterface := BuildingSound().jinit_BuildingSound_0()
    }

    initFields_BuildingSound() {
    }
    jinit_BuildingSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/building.wav")
        this.initFields_BuildingSound()
        return this
    }
    static getInstance_0() {
        return BuildingSound.f_soundInterface
    }
}


