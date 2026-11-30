; Generated Code Do Not Modify
; package org.allbinary.game.tick

class OptimizedTickableLayerProcessor extends LayerProcessor {

    initFields_OptimizedTickableLayerProcessor() {
    }
    jinit_OptimizedTickableLayerProcessor_0() {
        this.jinit_LayerProcessor_1(OptimizedTickableLayerManager().jinit_OptimizedTickableLayerManager_0())
        this.initFields_OptimizedTickableLayerProcessor()
        return this
    }
    processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) {
        l_tickableInterface := l_layerInterface
        l_tickableInterface.processTick_1(l_allBinaryLayerManager)
    }
    isProcessorLayer_1(l_layerInterface) {
        if (l_layerInterface.implmentsTickableInterface_0()) {
            return true
        } else {
            return false
        }
    }
}


