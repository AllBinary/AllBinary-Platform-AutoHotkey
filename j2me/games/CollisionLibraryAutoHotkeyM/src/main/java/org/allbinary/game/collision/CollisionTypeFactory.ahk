; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollisionTypeFactory extends JObject {
    f_NONE := JNull
    f_DAMAGE := JNull
    f_PICKUP := JNull
    f_COLLISION := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "CollisionTypeFactory")
            return
        CollisionTypeFactory.f_SINGLETON := CollisionTypeFactory().jinit_CollisionTypeFactory_0()
    }

    initFields_CollisionTypeFactory() {
        this.f_NONE := CollisionType().jinit_CollisionType_1("None")
        this.f_DAMAGE := CollisionType().jinit_CollisionType_1("Damage")
        this.f_PICKUP := CollisionType().jinit_CollisionType_1("Pickup")
        this.f_COLLISION := CollisionType().jinit_CollisionType_1("Collision")
    }

    jinit_CollisionTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CollisionTypeFactory()
        return this
    }
    static getInstance_0() {
        return CollisionTypeFactory.f_SINGLETON
    }
}


