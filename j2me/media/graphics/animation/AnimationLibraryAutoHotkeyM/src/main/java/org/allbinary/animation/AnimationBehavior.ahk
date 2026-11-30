; Generated Code Do Not Modify
; package org.allbinary.animation

class AnimationBehavior extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnimationBehavior")
            return
        AnimationBehavior.f_instance := AnimationBehavior().jinit_AnimationBehavior_0()
    }

    initFields_AnimationBehavior() {
    }

    jinit_AnimationBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_AnimationBehavior()
        return this
    }
    static getInstance_0() {
        return AnimationBehavior.f_instance
    }
    reset_0() {
    }
}


