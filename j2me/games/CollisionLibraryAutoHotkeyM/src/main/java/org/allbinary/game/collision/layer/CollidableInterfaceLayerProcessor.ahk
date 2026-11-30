; Generated Code Do Not Modify
; package org.allbinary.game.collision.layer

class CollidableInterfaceLayerProcessor extends LayerProcessor {

    initFields_CollidableInterfaceLayerProcessor() {
    }
    jinit_CollidableInterfaceLayerProcessor_0() {
        this.jinit_LayerProcessor_1(CollidableInterfaceLayerManager().jinit_CollidableInterfaceLayerManager_0())
        this.initFields_CollidableInterfaceLayerProcessor()
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        l_collidableInterfaceCompositeInterface := l_layerInterface
        if (l_collidableInterfaceCompositeInterface.getCollidableInferface_0().isCollidable_1(l_collidableInterfaceCompositeInterface)) {
            AllBinaryCollisionManager.getInstance_0().process_3(this.getLayerManager_0(), l_collidableInterfaceCompositeInterface, l_index)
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


