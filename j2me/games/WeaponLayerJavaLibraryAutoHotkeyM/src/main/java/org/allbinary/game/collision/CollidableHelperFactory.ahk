; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollidableHelperFactory extends JObject {

    initFields_CollidableHelperFactory() {
    }

    jinit_CollidableHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CollidableHelperFactory()
        return this
    }
    static getInstance_0() {
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_COLLISIONS_WITH_SOURCE)) {
            return CollisionHelper().jinit_CollisionHelper_1(AllBinaryLayer.f_NULL_ALLBINARY_LAYER)
        } else {
            return SourceCollisionHelper().jinit_SourceCollisionHelper_1(AllBinaryLayer.f_NULL_ALLBINARY_LAYER)
        }
    }
}


