; Generated Code Do Not Modify
; package org.allbinary.animation

class SequentialAnimationInterface extends JObject {
    static jinterfaces := " AnimationInterface SequenceInterface "

    jinit_SequentialAnimationInterface_0() {
        return this
    }
    getSize_0() {
        throw JR.abstractMethod("getSize")
    }
    previousFrame_0() {
        throw JR.abstractMethod("previousFrame")
    }
}


