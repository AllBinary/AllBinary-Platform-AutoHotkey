; Generated Code Do Not Modify
; package org.allbinary.animation

class AnimationBehaviorFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnimationBehaviorFactory")
            return
        AnimationBehaviorFactory.f_instance := AnimationBehaviorFactory().jinit_AnimationBehaviorFactory_0()
    }

    initFields_AnimationBehaviorFactory() {
    }

    jinit_AnimationBehaviorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AnimationBehaviorFactory()
        return this
    }
    static getInstance_0() {
        return AnimationBehaviorFactory.f_instance
    }
    getOrCreateInstance_0() {
        return AnimationBehavior.getInstance_0()
    }
}


