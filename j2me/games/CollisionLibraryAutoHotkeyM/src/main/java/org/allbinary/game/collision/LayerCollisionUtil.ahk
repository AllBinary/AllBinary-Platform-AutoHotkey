; Generated Code Do Not Modify
; package org.allbinary.game.collision

class LayerCollisionUtil extends JObject {
    f_collisionProcessor := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerCollisionUtil")
            return
        LayerCollisionUtil.f_instance := LayerCollisionUtil().jinit_LayerCollisionUtil_0()
    }

    initFields_LayerCollisionUtil() {
    }
    static getInstance_0() {
        return LayerCollisionUtil.f_instance
    }
    jinit_LayerCollisionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LayerCollisionUtil()
        l_features := Features.getInstance_0()
        l_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        if ((OpenGLFeatureUtil.getInstance_0().isAnyThreed_0() && (!l_features.isFeature_1(l_gameFeatureFactory.f_COLLISIONS_FORCED_TWO_DIMENSIONAL)))) {
            this.f_collisionProcessor := CollisionThreedProcessor().jinit_CollisionThreedProcessor_0()
        } else {
            this.f_collisionProcessor := Collision2DProcessor().jinit_Collision2DProcessor_0()
        }
        return this
    }
    isCollision_2(l_myLayer, l_myLayer2) {
        return this.f_collisionProcessor.isCollision_2(l_myLayer, l_myLayer2)
    }
}


