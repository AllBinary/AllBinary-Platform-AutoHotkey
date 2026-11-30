; Generated Code Do Not Modify
; package org.allbinary.game.input

class OptimizedGameInputLayerProcessorForCollidableLayer extends LayerProcessor {

    initFields_OptimizedGameInputLayerProcessorForCollidableLayer() {
    }
    jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0() {
        this.jinit_LayerProcessor_1(OptimizedGameInputLayerManager().jinit_OptimizedGameInputLayerManager_0())
        this.initFields_OptimizedGameInputLayerProcessorForCollidableLayer()
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        l_gameInputInterface := l_layerInterface
        l_gameInputInterface.processInput_1(l_allBinaryLayerManager)
    }
    isProcessorLayer_1(l_layerInterface) {
        if (l_layerInterface.implmentsGameInputInterface_0()) {
            return true
        } else {
            return false
        }
    }
}


