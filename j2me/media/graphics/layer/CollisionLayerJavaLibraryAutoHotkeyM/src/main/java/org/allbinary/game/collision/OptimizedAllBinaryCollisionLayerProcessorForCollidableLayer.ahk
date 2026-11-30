; Generated Code Do Not Modify
; package org.allbinary.game.collision

class OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer extends LayerProcessor {

    initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer() {
    }
    jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0() {
        this.jinit_LayerProcessor_1(OptimizedAllBinaryCollisionLayerManager().jinit_OptimizedAllBinaryCollisionLayerManager_0())
        this.initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer()
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_startIndex) {
        l_collidableInterfaceCompositeInterface := l_layerInterface
        l_collidableBase := l_collidableInterfaceCompositeInterface.getCollidableInferface_0()
        if (l_collidableBase.isCollidable_1(l_collidableInterfaceCompositeInterface)) {
            l_layerManager := this.getLayerManager_0()
            l_size := l_layerManager.getSize_0()
            l_collidableInterfaceCompositeInterface2 := JNull
            l_collidableBase2 := JNull
            l_index := JR.i32(l_startIndex + 1)
            jforN70574 := true
            while ((jforN70574 ? (jforN70574 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_collidableInterfaceCompositeInterface2 := l_layerManager.getLayerAt_1(l_index)
                l_collidableBase2 := l_collidableInterfaceCompositeInterface2.getCollidableInferface_0()
                if ((l_collidableBase2.isCollidable_1(l_collidableInterfaceCompositeInterface) && l_collidableBase.isCollision_2(l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2))) {
                    l_collidableBase.collide_2(l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2)
                    l_collidableBase2.collide_2(l_collidableInterfaceCompositeInterface2, l_collidableInterfaceCompositeInterface)
                }
            }
        }
    }
    isProcessorLayer_1(l_layerInterface) {
        if (l_layerInterface.implmentsCollidableInterface_0()) {
            return true
        } else {
            return false
        }
    }
}


