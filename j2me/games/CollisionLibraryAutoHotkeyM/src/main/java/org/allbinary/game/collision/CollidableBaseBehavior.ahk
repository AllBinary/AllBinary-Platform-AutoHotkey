; Generated Code Do Not Modify
; package org.allbinary.game.collision

class CollidableBaseBehavior extends JObject {
    static jinterfaces := " CollidableInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_layerCollisionUtil := JNull
    f_collidable := false

    initFields_CollidableBaseBehavior() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_layerCollisionUtil := LayerCollisionUtil.getInstance_0()
        this.f_collidable := true
    }
    jinit_CollidableBaseBehavior_1(l_collidable) {
        this.jinit_JObject_0()
        this.initFields_CollidableBaseBehavior()
        this.f_collidable := l_collidable
        return this
    }
    update_0() {
    }
    getName_0() {
        return JR.getClass(this).getName_0()
    }
    setCollidable_1(l_collidable) {
        this.f_collidable := l_collidable
    }
    isCollidable_1(l_ownerLayer) {
        return this.f_collidable
    }
    collide_2(l_ownerLayer, l_allbinaryCollidableLayer) {
        throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_NOT_IMPLEMENTED).append_1(CommonLabels.getInstance_0().f_COLON_SEP).append_1(JR.getClass(this).getName_0()).toString_0()))
    }
    isCollision_2(l_ownerLayer, l_collisionLayer) {
        return this.f_layerCollisionUtil.isCollision_2(l_ownerLayer, l_collisionLayer)
    }
    isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        return this.f_layerCollisionUtil.isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
    }
    collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    paint_2(l_ownerLayer, l_graphics) {
    }
    getCollisionTypeWith_1(l_layerInterface) {
        return CollisionTypeFactory.getInstance_0().f_NONE
    }
}


