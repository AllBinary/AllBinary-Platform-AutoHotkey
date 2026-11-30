; Generated Code Do Not Modify
; package org.allbinary.game.collision.layer

class AllBinaryCollisionManager extends JObject {
    static f_allBinaryCollisionManager := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryCollisionManager")
            return
        AllBinaryCollisionManager.f_allBinaryCollisionManager := AllBinaryCollisionManager().jinit_AllBinaryCollisionManager_0()
    }

    initFields_AllBinaryCollisionManager() {
    }
    jinit_AllBinaryCollisionManager_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryCollisionManager()
        return this
    }
    static getInstance_0() {
        return AllBinaryCollisionManager.f_allBinaryCollisionManager
    }
    process_3(l_layerManager, l_collidableInterfaceCompositeInterface, l_startIndex) {
        l_size := l_layerManager.getSize_0()
        l_index := JR.i32(l_startIndex + 1)
        jforN69969 := true
        while ((jforN69969 ? (jforN69969 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_collidableInterfaceCompositeInterface2 := l_layerManager.getLayerAt_1(l_index)
            this.collide_3(l_layerManager, l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2)
        }
    }
    collide_3(l_layerManager, l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2) {
        l_collidableBase2 := l_collidableInterfaceCompositeInterface2.getCollidableInferface_0()
        l_collidableBase := l_collidableInterfaceCompositeInterface.getCollidableInferface_0()
        if (l_collidableBase2.isCollidable_1(l_collidableInterfaceCompositeInterface)) {
            if (l_collidableBase.isCollisionInterface_2(l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2)) {
                l_collidableBase.collideInterface_2(l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2)
                l_collidableBase2.collideInterface_2(l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface)
            }
        }
    }
}


