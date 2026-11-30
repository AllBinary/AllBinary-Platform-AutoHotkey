; Generated Code Do Not Modify
; package org.allbinary.media.audio

class CompositeSound extends Sound {

    initFields_CompositeSound() {
    }
    jinit_CompositeSound_1(l_resource) {
        this.jinit_Sound_1(l_resource)
        this.initFields_CompositeSound()
        return this
    }
    init_0() {
        this.setPlayerP_1(PlayerComposite().jinit_PlayerComposite_2(AllBinaryMediaManager.createPlayer_1(this.getResource_0()), 570))
    }
}


