; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollidableNeverCollideBehaviorFactory extends CollidableBaseBehaviorFactory {
    f_instance := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "CollidableNeverCollideBehaviorFactory")
            return
        CollidableNeverCollideBehaviorFactory.f_instanceC := CollidableNeverCollideBehaviorFactory().jinit_CollidableNeverCollideBehaviorFactory_0()
    }

    initFields_CollidableNeverCollideBehaviorFactory() {
        this.f_instance := CollidableNeverCollideBehavior().jinit_CollidableNeverCollideBehavior_1(false)
    }

    jinit_CollidableNeverCollideBehaviorFactory_0() {
        this.jinit_CollidableBaseBehaviorFactory_0()
        this.initFields_CollidableNeverCollideBehaviorFactory()
        return this
    }
    static getInstance_0() {
        return CollidableNeverCollideBehaviorFactory.f_instanceC
    }
    createBehavior_0() {
        return this.f_instance
    }
}


