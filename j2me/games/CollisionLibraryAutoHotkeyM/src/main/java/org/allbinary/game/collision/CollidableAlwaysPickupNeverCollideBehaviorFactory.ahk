; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollidableAlwaysPickupNeverCollideBehaviorFactory extends CollidableBaseBehaviorFactory {
    f_instance := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "CollidableAlwaysPickupNeverCollideBehaviorFactory")
            return
        CollidableAlwaysPickupNeverCollideBehaviorFactory.f_instanceC := CollidableAlwaysPickupNeverCollideBehaviorFactory().jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0()
    }

    initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory() {
        this.f_instance := CollidableAlwaysPickupNeverCollideBehavior().jinit_CollidableAlwaysPickupNeverCollideBehavior_0()
    }

    jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0() {
        this.jinit_CollidableBaseBehaviorFactory_0()
        this.initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory()
        return this
    }
    static getInstance_0() {
        return CollidableAlwaysPickupNeverCollideBehaviorFactory.f_instanceC
    }
    createBehavior_0() {
        return this.f_instance
    }
}


